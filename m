From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ddclient: generic secrets
Date: Fri, 25 Jul 2025 19:08:01 +0000
Message-ID: <423898.rc2231832341@nixpkgs.nixlore.dev>
In-Reply-To: <423898.patch.6ad9c8f08e66@nixpkgs.nixlore.dev>
References: <423898@nixpkgs.nixlore.dev> <423898.patch.6ad9c8f08e66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423898#discussion_r2231832341
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
> @@ -262,6 +262,17 @@ in
>        lib.optional (cfg.use != "")
>          "Setting `use` is deprecated, ddclient now supports `usev4` and `usev6` for separate IPv4/IPv6 configuration.";
>  
> +    assertions = [
> +      {
> +        assertion = !((cfg.passwordFile != null) && (cfg.secretsFile != null));
> +        message = "You cannot use both passwordFile and secretsFile at the same time.";

I don't think these assertion messages have any context when presented to the user, so I'd personally change e.g. "passwordFile" to "services.ddclient.passwordFile".

I plan on approving the PR, but wait a few days with merging. So if you agree about being explicit about the option names, just force push in the meantime :-)
