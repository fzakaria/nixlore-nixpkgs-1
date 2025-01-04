From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firebase-tools: enable building on node 22
Date: Sat, 04 Jan 2025 01:26:30 +0000
Message-ID: <370752.rc1902261412@nixpkgs.nixlore.dev>
In-Reply-To: <370752.rc1902253641@nixpkgs.nixlore.dev>
References: <370752@nixpkgs.nixlore.dev> <370752.rc1902253641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370752#discussion_r1902261412
X-GitHub-Login: sarahec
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

See my note below. TL;dr -- you're right, this could be an update to the shrinkwrap only. Shall I make that change (removing the override)?
