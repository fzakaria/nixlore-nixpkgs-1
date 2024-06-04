From: "FuZzledd" <FuZzledd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Davis default configuration doesn't typecheck / nginx config can't be disabled
Date: Tue, 04 Jun 2024 21:23:26 +0000
Message-ID: <317303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317303
X-GitHub-Login: FuZzledd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default value of the `nginx` option at https://github.com/NixOS/nixpkgs/blob/57610d2f8f0937f39dbd72251e9614b1561942d8/nixos/modules/services/web-apps/davis.nix#L223 is `null`, but the type is a `submodule`. This is means that
- It doesn't typecheck without setting `nginx` to some module
- You can't disable its changes to the nginx config easily.

If the intention is to enable it by default, the default value should be set to `{}`, like in the example configuration, and if the intention is to let it be disabled (by default or not), the type should be changed to `nullOr submodule (rest of type)`

@Ramblurr

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317303
