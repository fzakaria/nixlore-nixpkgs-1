From: "daedric" <daedric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Entire ente.io stack
Date: Wed, 05 Mar 2025 19:32:10 +0000
Message-ID: <292641.c2701880806@nixpkgs.nixlore.dev>
In-Reply-To: <292641@nixpkgs.nixlore.dev>
References: <292641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292641#issuecomment-2701880806
X-GitHub-Login: daedric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello folks,
I've started playing around with Museum since it is the most important part (and the one I'm most comfortable with, a backend).

Long story short, I've made possible to run museum this way:

```
  services.museum = {
    enable = false;
    hostName = "api.ente.xxx";
    enteHostName = "ente.xxx"; # not used
    credentials = config.age.secrets."ente.credentials.yaml".path;
    config = {
      # This needs to be here despite the optional comment
      # Passkey support (optional)
      # Use case: MFA
      webauthn = {
        # Our "Relying Party" ID. This scopes the generated credentials.
        # See: https://www.w3.org/TR/webauthn-3/#rp-id
        rpid = "localhost";
        # Whitelist of origins from where we will accept WebAuthn requests.
        # See: https://github.com/go-webauthn/webauthn
        rporigins = [
          "http://localhost:3001"
        ];
      };
      internal = {
        admins=["1580559962386438"];
        disable-registration = true;
      };
      smtp = {
        host = "SomeHost";
        port = 587;
        email = "ente@SomeMail";
        sender-name = "Ente Gallery";
      };
      s3 = {
        are_local_buckets = false;
        use_path_style_urls = false;
        b2-eu-cen = {
          endpoint = "https://s3.eu-central-003.backblazeb2.com";
          region = "eu-central-2";
          bucket = "xxxx";
        };
      };
    };
  };
```

I took the "credentials.yaml" route instead of environment variable.

The module can be found there: https://gist.github.com/daedric/336c11e809868dbef559f63eb6566d20

Here are the main pain points I've encountered and not solved:
- Did not even try the frontend. They need to be built with an env variable to talk to your server
- Museum, when using a production environment requires a file to be found you likely don't care. This is why the service is started with a "local" env. This is the most painless way.
- You can't configure where the migrations are. So I linked them where Museum wanted to find them.
- You cannot configure a port on museum (one could patch the code upstream)
- And the main pain point: while I could connect with the android app and the desktop one on both Linux and Windows. Both desktop app CANNOT display the images. I have no idea why. I've been able to use ente-cli to export the image so they download well.

I've not opened a discussion on their git repository, since it is self-hosted, I would rather not bother them before digging more what's happening.
You could see what I've done as a way to backup your images :D
