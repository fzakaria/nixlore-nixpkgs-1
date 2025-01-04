From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firebase-tools: enable building on node 22
Date: Sat, 04 Jan 2025 01:04:45 +0000
Message-ID: <370752.rc1902257847@nixpkgs.nixlore.dev>
In-Reply-To: <370752.rc1902253641@nixpkgs.nixlore.dev>
References: <370752@nixpkgs.nixlore.dev> <370752.rc1902253641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370752#discussion_r1902257847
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

Maybe I'm misunderstanding something, but using the `override` makes the change to the locked packages explicit. 

Let's say that a later update changes package.json in a way that doesn't affect ajv (and thus nan). Chances are, they'll regenerate the shrinkwrap from scratch and it would revert to the broken nan@2.17.0. 

Defining the override makes it explicit that we need this later version of nan to support Node 22+.

Am I wrong?
