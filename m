From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tesseract: 5.3.4 -> 5.5.0
Date: Fri, 22 Nov 2024 19:59:11 +0000
Message-ID: <353902.rc1854580564@nixpkgs.nixlore.dev>
In-Reply-To: <353902.patch.494d5c1958a9@nixpkgs.nixlore.dev>
References: <353902@nixpkgs.nixlore.dev> <353902.patch.494d5c1958a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353902#discussion_r1854580564
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytesseract/default.nix b/pkgs/development/python-modules/pytesseract/default.nix
> @@ -37,6 +37,10 @@ buildPythonPackage rec {
>      packaging
>      pillow
>    ];
> +  disabledTests = [
> +    "incorrect_tessdata_dir"
> +    "invalid_tessdata_dir"
> +  ];

```suggestion
   disabledTests = [
    # https://github.com/madmaze/pytesseract/pull/559
    "incorrect_tessdata_dir"
    "invalid_tessdata_dir"
  ];
```

Should link to upstream conversation around issues seen.
