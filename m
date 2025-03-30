From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale: 1.80.3 -> 1.82.0
Date: Sun, 30 Mar 2025 14:40:45 +0000
Message-ID: <393600.c2764593385@nixpkgs.nixlore.dev>
In-Reply-To: <393600@nixpkgs.nixlore.dev>
References: <393600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393600#issuecomment-2764593385
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `containerboot` message seems normal -- maybe because that test is [skipped in the base case](https://github.com/NixOS/nixpkgs/blob/5e5402ecbcb27af32284d4a62553c019a3a49ea6/pkgs/by-name/ta/tailscale/package.nix#L124)?

The new failure seems caused by [this commit](https://github.com/tailscale/tailscale/commit/d0c50c60720b1ef8569bc6f9becf3ab849f9197a) -- trying to see if there's something we need to change for the test to pass, but skipping `TestOnTailnetDefaultAutoUpdate` lets the build complete.
