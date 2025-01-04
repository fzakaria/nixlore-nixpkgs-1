From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firebase-tools: enable building on node 22
Date: Sat, 04 Jan 2025 00:55:49 +0000
Message-ID: <370752.rc1902256185@nixpkgs.nixlore.dev>
In-Reply-To: <370752.rc1902253641@nixpkgs.nixlore.dev>
References: <370752@nixpkgs.nixlore.dev> <370752.rc1902253641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370752#discussion_r1902256185
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firebase-tools/001-override-nan.patch b/pkgs/by-name/fi/firebase-tools/001-override-nan.patch
> @@ -0,0 +1,54 @@
> [...]
> ++++ b/package.json
> +@@ -98,6 +98,9 @@
> +       "src/test/**/*"
> +     ]
> +   },
> ++  "overrides" : {
> ++    "nan": "^2.22.0"
> ++  },

Reformulating, my main complaint is this: why add an override when you could have just only updated nan with `npm update nan`? Should be the same result and have no change in the package.json
