From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certspotter: init at 0.17.0; nixos/certspotter: init
Date: Tue, 24 Oct 2023 20:58:06 +0000
Message-ID: <262915.rc1370803621@nixpkgs.nixlore.dev>
In-Reply-To: <262915.rc1369097279@nixpkgs.nixlore.dev>
References: <262915@nixpkgs.nixlore.dev> <262915.rc1369097279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262915#discussion_r1370803621
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/certspotter.nix b/nixos/modules/services/monitoring/certspotter.nix
> @@ -0,0 +1,126 @@
> [...]
> +    ];
> +
> +    services.certspotter.sendmailPath = lib.mkMerge [
> +      (lib.mkIf (config.services.mail.sendmailSetuidWrapper != null) (lib.mkOptionDefault "/run/wrappers/bin/sendmail"))
> +      (lib.mkIf (config.services.mail.sendmailSetuidWrapper == null) (lib.mkOptionDefault "/run/current-system/sw/bin/false"))
> +    ];
> +
> +    users.users.certspotter = {

One of uniformity: it makes it easier to keep track of where state is stored for all the units one has.

It also handles changes in configuration somewhat better: TTBOMK `createHome` will create it only if the user doesn't exist and will do nothing otherwise. If e.g. someone changes their configuration to run this unit with a different group, the directory will not be chgrped. `StateDirectory` OTOH will.
