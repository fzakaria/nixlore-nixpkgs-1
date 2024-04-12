From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hidviz: Init at 0.2
Date: Fri, 12 Apr 2024 23:00:08 +0000
Message-ID: <303695.rc1563317307@nixpkgs.nixlore.dev>
In-Reply-To: <303695.patch.d3992ec28ba6@nixpkgs.nixlore.dev>
References: <303695@nixpkgs.nixlore.dev> <303695.patch.d3992ec28ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303695#discussion_r1563317307
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hidviz/package.nix b/pkgs/by-name/hi/hidviz/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    protobuf
> +    asio
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/hidviz/hidviz";
> +    description = "A GUI application for in-depth analysis of USB HID class devices.";
> +    license = licenses.gpl3;

`licenses.gpl3` is discouraged due to ambiguity, and `licenses.gpl3Only` (i.e. later GPL versions are not used) or `licenses.gpl3Plus` ("version 3 of the License, or (at your option) any later version") are encouraged instead

Looking at the upstream code, this seems to be `gpl3Plus`

```suggestion
    license = licenses.gpl3Plus;
```
