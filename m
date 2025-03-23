From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pocket-id: init, pocket-id: init at 0.45.0
Date: Sun, 23 Mar 2025 17:33:30 +0000
Message-ID: <381867.c2746330493@nixpkgs.nixlore.dev>
In-Reply-To: <381867@nixpkgs.nixlore.dev>
References: <381867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381867#issuecomment-2746330493
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue was introduced in https://github.com/pocket-id/pocket-id/commit/269b5a3c9249bb8081c74741141d3d5a69ea42a2 which added translations.

The related changes are strings being changed to functions that return the localized string, one example:
```diff
diff --git a/frontend/src/lib/components/confirm-dialog/index.ts b/frontend/src/lib/components/confirm-dialog/index.ts
index 8812a60..575fa87 100644
--- a/frontend/src/lib/components/confirm-dialog/index.ts
+++ b/frontend/src/lib/components/confirm-dialog/index.ts
@@ -1,12 +1,13 @@
 import { writable } from 'svelte/store';
 import ConfirmDialog from './confirm-dialog.svelte';
+import { m } from '$lib/paraglide/messages';
 
 export const confirmDialogStore = writable({
 	open: false,
 	title: '',
 	message: '',
 	confirm: {
-		label: 'Confirm',
+		label: m.confirm(),
 		destructive: false,
 		action: () => {}
 	}
```
When building the frontend without nix using `npm run build`, it remains a function which works:
```js
# file: frontend/build/server/chunks/index6-C4mz7F_P.js
const confirmDialogStore = writable({
  open: false,
  title: "",
  message: "",
  confirm: {
    label: /* @__PURE__ */ confirm(),    // <---------
    destructive: false,
    action: () => {
    }
  }
});
```
However when building the frontend with `nix build .#pocket-id.frontend`, this function becomes `undefined` and you get the error that it's not a function:
```js
# file: result/lib/pocket-id-frontend/dist/server/chunks/index6-DDwLwj9D.js
const confirmDialogStore = writable({
  open: false,
  title: "",
  message: "",
  confirm: {
    label: (undefined)(),     // <----------
    destructive: false,
    action: () => {
    }
  }
});
```
And when building with nix, there are warnings that don't happen with only npm:
```console
▲ [WARNING] Cannot find base config file "./.svelte-kit/tsconfig.json" [tsconfig.json]
```
and
```console
src/lib/components/confirm-dialog/index.ts (10:11): "confirm" is not exported by "src/lib/paraglide/messages/_index.js", imported by "src/lib/components/confirm-dialog/index.ts".
src/lib/components/error.svelte (14:45): "go_back_to_home" is not exported by "src/lib/paraglide/messages/_index.js", imported by "src/lib/components/error.svelte".
src/lib/components/error.svelte (11:44): "something_went_wrong" is not exported by "src/lib/paraglide/messages/_index.js", imported by "src/lib/components/error.svelte".
src/lib/components/logo.svelte (11:85): "logo" is not exported by "src/lib/paraglide/messages/_index.js", imported by "src/lib/components/logo.svelte".
<425 similar lines omitted>
```
