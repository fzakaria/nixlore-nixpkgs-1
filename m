From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/suricata: Fix module and add to module-list
Date: Sat, 19 Oct 2024 18:35:17 +0000
Message-ID: <349826.rc1807446770@nixpkgs.nixlore.dev>
In-Reply-To: <349826.patch.9e608d46a92c@nixpkgs.nixlore.dev>
References: <349826@nixpkgs.nixlore.dev> <349826.patch.9e608d46a92c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349826#discussion_r1807446770
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/suricata/settings.nix b/nixos/modules/services/networking/suricata/settings.nix
> @@ -603,12 +702,14 @@ in
>      "reference-config-file" = mkOption {
>        type = types.str;
>        default = "${cfg.package}/etc/suricata/reference.config";
> +      defaultText = "/etc/suricata/reference.config";

defaultText should represent the default, not something else. Please try `defaultText = "\${config.services.suricata.package}/etc/suricata/reference.config"`.
