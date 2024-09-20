From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add support for building fully dm-verity protected images with systemd-repart
Date: Fri, 20 Sep 2024 15:06:18 +0000
Message-ID: <343252.rc1768787288@nixpkgs.nixlore.dev>
In-Reply-To: <343252.rc1768768657@nixpkgs.nixlore.dev>
References: <343252@nixpkgs.nixlore.dev> <343252.rc1768768657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343252#discussion_r1768787288
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-verity-store.nix b/nixos/modules/image/repart-verity-store.nix
> @@ -0,0 +1,209 @@
> [...]
> +in
> +{
> +  options.image.repart.verityStore = {
> +    enable = lib.mkEnableOption "enable building images with a dm-verity protected store";
> +
> +    ukiPath = lib.mkOption {
> +      type = lib.types.str;
> +      default = "/EFI/Linux/${config.system.boot.loader.ukiFile}";

Hmm, is this actually something that needs to be considered?

The injection of the generated UKI is done by the module in the final image build, the user doesn't need to specify it manually in `contents` of the ESP repart config.

And in case the target path on the ESP should be different from `/EFI/Linux/${...ukiFile}` the `ukiPath` option would be the way to handle that (as is done in the test now to boot the UKI directly rather than going through systemd-boot).
