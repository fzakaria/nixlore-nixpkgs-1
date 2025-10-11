From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invidious: Stopped working with inv-sig-helper?
Date: Sat, 11 Oct 2025 16:25:16 +0000
Message-ID: <415116.c3393474338@nixpkgs.nixlore.dev>
In-Reply-To: <415116@nixpkgs.nixlore.dev>
References: <415116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415116#issuecomment-3393474338
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to make things "work" by running invidious companion in docker, following the [installation instructions](https://docs.invidious.io/installation/). Obviously not a generally acceptable solution, but for me, it's better than nothing.

NixOS config looks like:
```nix
  services.invidious = {
    # [...]

    # Turn this off. It's replaced by invidious companion.
    sig-helper.enable = false;
    settings = {
      # [...]

      # Add these settings:
      invidious_companion = [
        {
          private_url = "http://localhost:8282/companion";
        }
      ];
      # Generate as per https://docs.invidious.io/installation/
      invidious_companion_key = invidiousCompanionSecret;
    };
  };
  # Run invidious companion in a docker container until deno packages are supported in
  # nixpkgs. Ref:
  # https://github.com/NixOS/nixpkgs/issues/415116#issuecomment-3326087868
  virtualisation.docker.enable = true;
  virtualisation.oci-containers = {
    backend = "docker";
    containers = {
      invidious-companion = {
        image = "quay.io/invidious/invidious-companion:latest";
        ports = ["127.0.0.1:8282:8282"];
        volumes = [
          "companioncache:/var/tmp/youtubei.js:rw"
        ];
        environment = {
          # Same as configured on invidious above.
          SERVER_SECRET_KEY = invidiousCompanionSecret;
        };
      };
    };
```
