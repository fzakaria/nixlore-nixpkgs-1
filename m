From: "Halbaroth" <Halbaroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add `noNakedPointer` option to the ocaml package
Date: Tue, 06 May 2025 15:26:53 +0000
Message-ID: <404668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404668
X-GitHub-Login: Halbaroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR exposes the `--disable-naked-pointers` flag of the configure script of OCaml 4. This flag has been removed in OCaml 5, where it essentially becomes the default behavior.

The [Ancient library](https://github.com/OCamlPro/ocaml-ancient) requires this flag for OCaml 4.

Note that some OCaml packages does not function properly with OCaml 4 when this flag is enabled. I’m not an expert in Nix, and I don't know how to prevent Nix users from installing these packages with this flag.

I believe these changes should not cause compilation crashes, as the `--disable-naked-pointers` flag only changes the runtime behavior of OCaml. This means that issues related to the flag would only occur during runtime, not at compile time.

I tested the PR with the flake on https://github.com/Halbaroth/ocaml-ancient/tree/update-nix-flake 

`ocamlc -config` returns `naked_pointers: false` as expected.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/404668
base-commit: 34c9f250814e04564b216cff803ef5473062fcb6
