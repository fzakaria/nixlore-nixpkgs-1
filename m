From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: a fetchpatch* that can handle mbox files
Date: Tue, 22 Apr 2025 18:46:25 +0000
Message-ID: <400905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400905
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `fetchpatch` does work with _some_ mbox files, and this is used in a couple places in nixpkgs, e.g.: https://github.com/NixOS/nixpkgs/blob/7a619f6500987d2123f4d52e149d926c46fa7a78/pkgs/by-name/xe/xen/package.nix#L11-L14

Unfortunately this is only by chance, when the message is encoded as plain-text and the `---` begin marker can be found as-is.

For example if a mail is sent with `Content-Transfer-Encoding: base64`, fetchpatch cannot process it: https://lore.kernel.org/grub-devel/20250411103820.108548-1-tobias.heider@canonical.com/raw

For this specific case a workaround is to set `decode = "(grep '^[a-zA-Z0-9+/=]\\+$' | base64 -d)";`, but this does not generalize to other possible encodings.

Also mentioning https://github.com/NixOS/nixpkgs/issues/266556 so if someone is ever planning a `fetchpatch3` they are aware of this shortcoming.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/400905
