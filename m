From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: make it build with clang 19
Date: Fri, 20 Dec 2024 20:57:04 +0000
Message-ID: <366840.c2557706418@nixpkgs.nixlore.dev>
In-Reply-To: <366840@nixpkgs.nixlore.dev>
References: <366840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366840#issuecomment-2557706418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea why darwin is failing

```
warning: non-local `impl` definition, `impl` blocks should be written at the same level as their item
  --> mux/src/renderable.rs:23:86
   |
23 |     Debug, Clone, Copy, PartialEq, Eq, Default, Deserialize, Serialize, FromDynamic, ToDynamic,
   |                                                                                      ^--------
   |                                                                                      |
   |                                                                                      `ToDynamic` is not local
   |                                                                                      move the `impl` block outside of this constant `_IMPL_PLACEDYNAMIC_FOR_RenderableDimensions`
24 | )]
25 | pub struct RenderableDimensions {
   |            -------------------- `RenderableDimensions` is not local
   |
   = note: the derive macro `ToDynamic` defines the non-local `impl`, and may need to be changed
   = note: the derive macro `ToDynamic` may come from an old version of the `wezterm_dynamic_derive` crate, try updating your dependency with `cargo update -p wezterm_dynamic_derive`
   = note: an `impl` is never scoped, even when it is nested inside an item, as it may impact type checking outside of that item, which can be the case if neither the trait or the self type are at the same nesting level as the `impl`
   = note: items in an anonymous const item (`const _: () = { ... }`) are treated as in the same scope as the anonymous const's declaration for the purpose of this lint
   = note: this warning originates in the derive macro `ToDynamic` (in Nightly builds, run with -Z macro-backtrace for more info)
```
