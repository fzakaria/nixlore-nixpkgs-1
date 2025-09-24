From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Wed, 24 Sep 2025 16:05:42 +0000
Message-ID: <388939.rc2376308711@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc2373157513@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc2373157513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2376308711
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.nix b/nixos/modules/services/mail/postal.nix
> @@ -0,0 +1,537 @@
> [...]
> +          IRB.conf[:EVAL_HISTORY] = nil
> +        '';
> +
> +        wrapper = pkgs.writeShellScriptBin "postal-wrapper" ''
> +          export IRBRC=${irbRc}
> +          export POSTAL_CONFIG_FILE_PATH=${postalConfigFile}
> +          ${lib.optionalString (cfg.environmentFile != null) "export $(cat ${cfg.environmentFile} | xargs)"}
> +          ${lib.getExe pkgs.postal} $@

Done here https://github.com/NixOS/nixpkgs/pull/388939/commits/247b335c7f1ba422a04a9855ef942b02cf3fcbe4
