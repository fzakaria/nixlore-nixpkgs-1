From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Wed, 08 May 2024 14:23:17 +0000
Message-ID: <274052.rc1594125977@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1592897892@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1592897892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1594125977
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,278 @@
> [...]
> +  #endregion
> +
> +  #region Service configuration
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = !(cfg.pantalaimon.enable && cfg.pantalaimon.passwordFile == null);
> +        message = "Specify pantalaimon.passwordFile";

> I think this is more confusing to read, personally. I could rewrite it as `assertion = cfg.pantalaimon.enable == true && cfg.pantalaimon.passwordFile != null`? i dont quite remember the semantics for assertions

But in that case this assertion would always fire if `cfg.pantalaimon.enable` is false, as it would be `false && x`. The logical implication `a -> b` is equivalent to `!a || b`.
