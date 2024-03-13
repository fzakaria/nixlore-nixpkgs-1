From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.firefox.nativeMessagingHosts not working
Date: Wed, 13 Mar 2024 10:33:37 +0000
Message-ID: <281710.c1994065522@nixpkgs.nixlore.dev>
In-Reply-To: <281710@nixpkgs.nixlore.dev>
References: <281710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281710#issuecomment-1994065522
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue and was using this in my NixOS config until now:
```
    firefox = {
      package = pkgs.firefox-bin;
      enable = true;
      nativeMessagingHosts.packages = [ pkgs.tridactyl-native ];
    };
```
I commented out the `package = pkgs.firefox-bin;` section to get the default firefox package. So I got this now:
```
    firefox = {
      # package = pkgs.firefox-bin;
      enable = true;
      nativeMessagingHosts.packages = [ pkgs.tridactyl-native ];
    };
```
This is the only reference to Firefox in my config. The issue persists. Tridactyl does not find its native messenger.

I have not yet tried your workaround.

Edit:

Interesting. I tried to use your workaround, but home-manager complained about conflicting definitions:
```
       error: The option `home.file.".mozilla/native-messaging-hosts".source' has conflicting definition values:
       - In `/nix/store/ddnh5dcx1z38990c7h3fzzcy1vq7g9la-source/modules/programs/firefox.nix': "/nix/store/hz8qp9hyxh1c9n248pmlsz9fzg4gnd5y-ff_native-messaging-hosts/lib/mozilla/native-messaging-hosts"
       - In `/nix/store/zjhf9vplj4hcb15dc4l26gssw65lg8gd-source/home-manager/home-programs.nix': <derivation native-messaging-hosts>
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```
I had used the same config as mentioned above:

   ```
 firefox = {
      # package = pkgs.firefox-bin;
      enable = true;
      nativeMessagingHosts.packages = [ pkgs.tridactyl-native ];
    };
```
So I figured I'd try using  home mnager's firefox without the workaround first and voila, it works!

So just moving from the NixOS version to home manager was enough for me.
