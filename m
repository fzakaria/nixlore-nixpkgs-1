From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] extract_otp_secrets: init at 2.11.0 + dependencies
Date: Wed, 09 Jul 2025 17:18:53 +0000
Message-ID: <423777.rc2195555247@nixpkgs.nixlore.dev>
In-Reply-To: <423777.patch.5638c458ef84@nixpkgs.nixlore.dev>
References: <423777@nixpkgs.nixlore.dev> <423777.patch.5638c458ef84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423777#discussion_r2195555247
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extract_otp_secrets/package.nix b/pkgs/by-name/ex/extract_otp_secrets/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +      read from images, or read from text files. The secrets can be exported to
> +      JSON or CSV, or printed as QR codes to console.
> +    '';
> +    license = licenses.gpl3;
> +    homepage = "https://github.com/scito/extract_otp_secrets";
> +    maintainers = with maintainers; [ nova ];
> +    mainProgram = pname;
> +  };

```suggestion
  meta = {
    description = "Extracts OTP secrets from QR codes exported by 2FA apps";
    longDescription = ''
      Extracts one time password (OTP) secrets from QR codes exported by
      two-factor authentication (2FA) apps such as "Google Authenticator". The
      exported QR codes from authentication apps can be captured by camera,
      read from images, or read from text files. The secrets can be exported to
      JSON or CSV, or printed as QR codes to console.
    '';
    license = lib.licenses.gpl3Plus;
    homepage = "https://github.com/scito/extract_otp_secrets";
    maintainers = with lib.maintainers; [ nova ];
    mainProgram = pname;
  };
```
`lib.licenses.gplN` (where N is 2 or 3) are deprecated now, specify `gplNOnly` or `gplNPlus`. Judging by [the source](https://github.com/scito/extract_otp_secrets/blob/4d0b5db83f092fbc5267675c4b1a2b038350c3aa/src/extract_otp_secrets.py#L23), it's the latter
