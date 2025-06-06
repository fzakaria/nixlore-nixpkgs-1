From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/newt: init
Date: Fri, 06 Jun 2025 05:50:43 +0000
Message-ID: <414337.rc2131551756@nixpkgs.nixlore.dev>
In-Reply-To: <414337.patch.9501130c3886@nixpkgs.nixlore.dev>
References: <414337@nixpkgs.nixlore.dev> <414337.patch.9501130c3886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414337#discussion_r2131551756
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/newt.nix b/nixos/modules/services/networking/newt.nix
> @@ -0,0 +1,74 @@
> [...]
> +  cfg = config.services.newt;
> +in
> +{
> +  options = {
> +    services.newt = {
> +      enable = lib.mkEnableOption "Newt";
> +      # provide path to file to keep secrets out of the nix store
> +      configFile = lib.mkOption {

You might want to use `pkgs.formats` or `builtins.toJSON` to automatically generate these options and/or let the user configure them with Nix. The secret can then be handled with a special option that takes in a string that's an absolute path to a secrets file, as using a Nix path type will copy the secrets file to the store in certain circumstances.
