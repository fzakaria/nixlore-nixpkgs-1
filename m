From: "novahahn" <novahahn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] extract_otp_secrets: init at 2.11.0 + dependencies
Date: Wed, 09 Jul 2025 19:04:02 +0000
Message-ID: <423777.rc2195776964@nixpkgs.nixlore.dev>
In-Reply-To: <423777.rc2195539317@nixpkgs.nixlore.dev>
References: <423777@nixpkgs.nixlore.dev> <423777.rc2195539317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423777#discussion_r2195776964
X-GitHub-Login: novahahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extract_otp_secrets/package.nix b/pkgs/by-name/ex/extract_otp_secrets/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    pyzbar
> +    qrcode
> +    qreader_1
> +  ];
> +
> +  pythonRemoveDeps = [
> +    "opencv-contrib-python"
> +  ];

Otherwise I get an error that opencv-contrib-python is not installed during pythonRuntimeDepsCheck although opencv is present and build with contrib (by default). I'll try relaxing the dependency to just opencv instead.
