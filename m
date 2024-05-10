From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Fri, 10 May 2024 00:37:10 +0000
Message-ID: <274052.rc1596127262@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1592897892@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1592897892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1596127262
X-GitHub-Login: TheArcaneBrony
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

Oh, so it's basically "Check condition B if condition A is true"?
