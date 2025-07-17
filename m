From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.6.15 -> 0.6.16
Date: Thu, 17 Jul 2025 20:02:43 +0000
Message-ID: <425382.c3085314099@nixpkgs.nixlore.dev>
In-Reply-To: <425382@nixpkgs.nixlore.dev>
References: <425382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425382#issuecomment-3085314099
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least in an overlay build fails
```
7:55:37 PM [vite-plugin-svelte] WARNING: The following packages have a svelte field in their package.json but no exports condition for svelte.

@sveltejs/svelte-virtual-list@3.0.1

Please see https://github.com/sveltejs/vite-plugin-svelte/blob/main/docs/faq.md#missing-exports-condition for details.
vite v5.4.15 building for production...
7:55:37 PM [vite-plugin-svelte] /build/source/src/routes/(app)/notes/+page.svelte:53:9 'showArchivedChats' is not defined
51:               on:show={(e) => {
52:                 if (e.detail === 'archived-chat') {
53:                   showArchivedChats.set(true);
                      ^
54:                 }
55:               }}
[plugin:vite:resolve] [plugin vite:resolve] Module "node:url" has been externalized for browser compatibility, imported by "/build/source/node_modules/pyodide/pyodide.mjs". See https://vite.dev/guide/troubleshooting.html#module-externalized-for-browser-compatibility for more details.
[plugin:vite:resolve] [plugin vite:resolve] Module "node:fs" has been externalized for browser compatibility, imported by "/build/source/node_modules/pyodide/pyodide.mjs". See https://vite.dev/guide/troubleshooting.html#module-externalized-for-browser-compatibility for more details.
[plugin:vite:resolve] [plugin vite:resolve] Module "node:fs/promises" has been externalized for browser compatibility, imported by "/build/source/node_modules/pyodide/pyodide.mjs". See https://vite.dev/guide/troubleshooting.html#module-externalized-for-browser-compatibility for more details.
[plugin:vite:resolve] [plugin vite:resolve] Module "node:vm" has been externalized for browser compatibility, imported by "/build/source/node_modules/pyodide/pyodide.mjs". See https://vite.dev/guide/troubleshooting.html#module-externalized-for-browser-compatibility for more details.
[plugin:vite:resolve] [plugin vite:resolve] Module "node:path" has been externalized for browser compatibility, imported by "/build/source/node_modules/pyodide/pyodide.mjs". See https://vite.dev/guide/troubleshooting.html#module-externalized-for-browser-compatibility for more details.
[plugin:vite:resolve] [plugin vite:resolve] Module "node:crypto" has been externalized for browser compatibility, imported by "/build/source/node_modules/pyodide/pyodide.mjs". See https://vite.dev/guide/troubleshooting.html#module-externalized-for-browser-compatibility for more details.
[plugin:vite:resolve] [plugin vite:resolve] Module "node:child_process" has been externalized for browser compatibility, imported by "/build/source/node_modules/pyodide/pyodide.mjs". See https://vite.dev/guide/troubleshooting.html#module-externalized-for-browser-compatibility for more details.
[plugin:vite:resolve] [plugin vite:resolve] Module "node:path" has been externalized for browser compatibility, imported by "/build/source/node_modules/pyodide/pyodide.mjs". See https://vite.dev/guide/troubleshooting.html#module-externalized-for-browser-compatibility for more details.
[plugin:vite:resolve] [plugin vite:resolve] Module "node:url" has been externalized for browser compatibility, imported by "/build/source/node_modules/pyodide/pyodide.mjs". See https://vite.dev/guide/troubleshooting.html#module-externalized-for-browser-compatibility for more details.
7:55:40 PM [vite-plugin-svelte] /build/source/src/lib/components/workspace/Prompts/PromptEditor.svelte:14:11 PromptEditor has unused export property 'clone'. If it is for external reference only, please consider using `export const clone`
12: export let edit = false;
13: export let prompt = null;
14: export let clone = false;
               ^
15: const i18n = getContext("i18n");
16: let loading = false;
7:55:40 PM [vite-plugin-svelte] /build/source/src/lib/components/chat/Messages.svelte:24:11 Messages has unused export property 'prompt'. If it is for external reference only, please consider using `export const prompt`
22: export let chatId = "";
23: export let user = $_user;
24: export let prompt;
               ^
25: export let history = {};
26: export let selectedModels;
7:55:40 PM [vite-plugin-svelte] /build/source/src/lib/components/layout/Navbar.svelte:29:11 Navbar has unused export property 'title'. If it is for external reference only, please consider using `export const title`
27: const i18n = getContext("i18n");
28: export let initNewChat;
29: export let title = $WEBUI_NAME;
               ^
30: export let shareEnabled = false;
31: export let chat;
7:55:40 PM [vite-plugin-svelte] /build/source/src/lib/components/icons/SignOut.svelte:2:11 SignOut has unused export property 'strokeWidth'. If it is for external reference only, please consider using `export const strokeWidth`
1: <script lang="ts">export let className = "w-5 h-5";
2: export let strokeWidth = "1.5";
              ^
3: </script>
4:
7:55:40 PM [vite-plugin-svelte] /build/source/src/lib/components/chat/Placeholder.svelte:113:10 A11y: <img> element should have an alt attribute
111:                     }}
112:                   >
113:                     <img
                         ^
114:                       crossorigin="anonymous"
115:                       src={model?.info?.meta?.profile_image_url ??
7:55:41 PM [vite-plugin-svelte] /build/source/src/lib/components/chat/Navbar.svelte:29:11 Navbar has unused export property 'title'. If it is for external reference only, please consider using `export const title`
27: const i18n = getContext("i18n");
28: export let initNewChat;
29: export let title = $WEBUI_NAME;
               ^
30: export let shareEnabled = false;
31: export let chat;
7:55:42 PM [vite-plugin-svelte] /build/source/src/lib/components/icons/ChartBar.svelte:2:11 ChartBar has unused export property 'strokeWidth'. If it is for external reference only, please consider using `export const strokeWidth`
1: <script lang="ts">export let className = "size-4";
2: export let strokeWidth = "1.5";
              ^
3: </script>
4:
7:55:43 PM [vite-plugin-svelte] /build/source/src/lib/components/icons/DocumentChartBar.svelte:2:11 DocumentChartBar has unused export property 'strokeWidth'. If it is for external reference only, please consider using `export const strokeWidth`
1: <script lang="ts">export let className = "size-4";
2: export let strokeWidth = "1.5";
              ^
3: </script>
4:
7:55:43 PM [vite-plugin-svelte] /build/source/src/lib/components/admin/Settings/Tools.svelte:14:11 Tools has unused export property 'saveSettings'. If it is for external reference only, please consider using `export const saveSettings`
12: import AddServerModal from "$lib/components/AddServerModal.svelte";
13: import { getToolServerConnections, setToolServerConnections } from "$lib/apis/configs";
14: export let saveSettings;
               ^
15: let servers = null;
16: let showConnectionModal = false;
7:55:43 PM [vite-plugin-svelte] /build/source/src/lib/components/chat/Settings/Chats.svelte:17:11 Chats has unused export property 'saveSettings'. If it is for external reference only, please consider using `export const saveSettings`
15: import ArchivedChatsModal from "$lib/components/layout/ArchivedChatsModal.svelte";
16: const i18n = getContext("i18n");
17: export let saveSettings;
               ^
18: let importFiles;
19: let showArchiveConfirm = false;
7:55:44 PM [vite-plugin-svelte] /build/source/src/lib/components/chat/Settings/General.svelte:10:11 General has unused export property 'getModels'. If it is for external reference only, please consider using `export const getModels`
 8: import Textarea from "$lib/components/common/Textarea.svelte";
 9: export let saveSettings;
10: export let getModels;
               ^
11: let themes = ["dark", "light", "oled-dark"];
12: let selectedTheme = "system";
7:55:44 PM [vite-plugin-svelte] /build/source/src/lib/components/common/Folder.svelte:10:11 Folder has unused export property 'id'. If it is for external reference only, please consider using `export const id`
 8: import Plus from "../icons/Plus.svelte";
 9: export let open = true;
10: export let id = "";
               ^
11: export let name = "";
12: export let collapsible = true;
7:55:45 PM [vite-plugin-svelte] /build/source/src/lib/components/chat/ModelSelector/Selector.svelte:282:2 A11y: <div> with mouseenter handler must have an ARIA role
280:     id="model-selector-{id}-button"
281:   >
282:     <div
         ^
283:       class="flex w-full text-left px-0.5 bg-transparent truncate {triggerClassName} justify-between {($settings?.highContrastMode ??
284:       false)
7:55:45 PM [vite-plugin-svelte] /build/source/src/lib/components/ImportModal.svelte:11:11 ImportModal has unused export property 'onClose'. If it is for external reference only, please consider using `export const onClose`
 9: export let onImport = (e) => {
10: };
11: export let onClose = () => {
               ^
12: };
13: export let loadUrlHandler = () => {
7:55:45 PM [vite-plugin-svelte] /build/source/src/lib/components/channel/MessageInput.svelte:29:11 MessageInput has unused export property 'placeholder'. If it is for external reference only, please consider using `export const placeholder`
27: import Commands from "../chat/MessageInput/Commands.svelte";
28: import InputVariablesModal from "../chat/MessageInput/InputVariablesModal.svelte";
29: export let placeholder = $i18n.t("Send a Message");
               ^
30: export let transparentBackground = false;
31: export let id = null;
7:55:45 PM [vite-plugin-svelte] /build/source/src/lib/components/channel/MessageInput.svelte:30:11 MessageInput has unused export property 'transparentBackground'. If it is for external reference only, please consider using `export const transparentBackground`
28: import InputVariablesModal from "../chat/MessageInput/InputVariablesModal.svelte";
29: export let placeholder = $i18n.t("Send a Message");
30: export let transparentBackground = false;
               ^
31: export let id = null;
32: let draggedOver = false;
7:55:45 PM [vite-plugin-svelte] /build/source/src/lib/components/channel/MessageInput.svelte:31:11 MessageInput has unused export property 'id'. If it is for external reference only, please consider using `export const id`
29: export let placeholder = $i18n.t("Send a Message");
30: export let transparentBackground = false;
31: export let id = null;
               ^
32: let draggedOver = false;
33: let recording = false;
7:55:45 PM [vite-plugin-svelte] /build/source/src/lib/components/workspace/Models/ModelMenu.svelte:17:11 ModelMenu has unused export property 'user'. If it is for external reference only, please consider using `export const user`
15: import Link from "$lib/components/icons/Link.svelte";
16: const i18n = getContext("i18n");
17: export let user;
               ^
18: export let model;
19: export let shareHandler;
7:55:45 PM [vite-plugin-svelte] /build/source/src/lib/components/notes/NoteEditor/Chat.svelte:57:11 Chat has unused export property 'insertNoteHandler'. If it is for external reference only, please consider using `export const insertNoteHandler`
55: export let onEdited = () => {
56: };
57: export let insertNoteHandler = () => {
               ^
58: };
59: export let scrollToBottomHandler = () => {
7:55:45 PM [vite-plugin-svelte] /build/source/src/lib/components/icons/SparklesSolid.svelte:2:11 SparklesSolid has unused export property 'strokeWidth'. If it is for external reference only, please consider using `export const strokeWidth`
1: <script lang="ts">export let className = "w-4 h-4";
2: export let strokeWidth = "1.5";
              ^
3: </script>
4:
7:55:45 PM [vite-plugin-svelte] /build/source/src/lib/components/icons/Bars3BottomLeft.svelte:2:11 Bars3BottomLeft has unused export property 'strokeWidth'. If it is for external reference only, please consider using `export const strokeWidth`
1: <script lang="ts">export let className = "size-4";
2: export let strokeWidth = "1.5";
              ^
3: </script>
4:
7:55:46 PM [vite-plugin-svelte] /build/source/src/lib/components/layout/Navbar/Menu.svelte:29:11 Menu has unused export property 'shareEnabled'. If it is for external reference only, please consider using `export const shareEnabled`
27: import { getChatById } from "$lib/apis/chats";
28: const i18n = getContext("i18n");
29: export let shareEnabled = false;
               ^
30: export let shareHandler;
31: export let downloadHandler;
7:55:46 PM [vite-plugin-svelte] /build/source/src/lib/components/layout/Navbar/Menu.svelte:31:11 Menu has unused export property 'downloadHandler'. If it is for external reference only, please consider using `export const downloadHandler`
29: export let shareEnabled = false;
30: export let shareHandler;
31: export let downloadHandler;
               ^
32: export let chat;
33: export let onClose = () => {
7:55:47 PM [vite-plugin-svelte] /build/source/src/lib/components/chat/Controls/Controls.svelte:10:11 Controls has unused export property 'models'. If it is for external reference only, please consider using `export const models`
 8: import Collapsible from "$lib/components/common/Collapsible.svelte";
 9: import { user, settings } from "$lib/stores";
10: export let models = [];
               ^
11: export let chatFiles = [];
12: export let params = {};
7:55:47 PM [vite-plugin-svelte] /build/source/src/lib/components/chat/MessageInput/Commands.svelte:15:12 Commands has unused export property 'files'. If it is for external reference only, please consider using `export const files`
13:   export let show = false;
14:
15:   export let files = [];
                 ^
16:   export let command = '';
17:
7:55:50 PM [vite-plugin-svelte] /build/source/src/lib/components/admin/Settings/Models/ModelMenu.svelte:17:11 ModelMenu has unused export property 'user'. If it is for external reference only, please consider using `export const user`
15: import Link from "$lib/components/icons/Link.svelte";
16: const i18n = getContext("i18n");
17: export let user;
               ^
18: export let model;
19: export let exportHandler;
7:55:50 PM [vite-plugin-svelte] /build/source/src/lib/components/layout/ChatsModal.svelte:18:11 ChatsModal has unused export property 'emptyPlaceholder'. If it is for external reference only, please consider using `export const emptyPlaceholder`
16: export let show = false;
17: export let title = "Chats";
18: export let emptyPlaceholder = "";
               ^
19: export let shareUrl = false;
20: export let query = "";
7:55:54 PM [vite-plugin-svelte] /build/source/src/lib/components/icons/PencilSolid.svelte:2:11 PencilSolid has unused export property 'strokeWidth'. If it is for external reference only, please consider using `export const strokeWidth`
1: <script lang="ts">export let className = "w-4 h-4";
2: export let strokeWidth = "1.5";
              ^
3: </script>
4:
7:55:55 PM [vite-plugin-svelte] /build/source/src/lib/components/common/FileItemModal.svelte:34:7 A11y: '#' is not a valid href attribute
32:           <div class=" font-medium text-lg dark:text-gray-100">
33:             <a
34:               href="#"
                  ^
35:               class="hover:underline line-clamp-1"
36:               on:click|preventDefault={() => {
7:55:56 PM [vite-plugin-svelte] /build/source/src/lib/components/chat/Messages/ResponseMessage.svelte:61:11 ResponseMessage has unused export property 'rateMessage'. If it is for external reference only, please consider using `export const rateMessage`
59: export let editMessage;
60: export let saveMessage;
61: export let rateMessage;
               ^
62: export let actionMessage;
63: export let deleteMessage;
7:55:58 PM [vite-plugin-svelte] /build/source/src/lib/components/admin/Users/Groups/Display.svelte:6:11 Display has unused export property 'color'. If it is for external reference only, please consider using `export const color`
4: const i18n = getContext("i18n");
5: export let name = "";
6: export let color = "";
              ^
7: export let description = "";
8: </script>
7:55:58 PM [vite-plugin-svelte] /build/source/src/lib/components/admin/Settings/Models/Manage/ManageOllama.svelte:723:38 'createModelTag' is not defined
721:           {#if createModelDigest !== ''}
722:             <div class="flex flex-col mt-1">
723:               <div class="font-medium mb-1">{createModelTag}</div>
                                                  ^
724:               <div class="">
725:                 <div class="flex flex-row justify-between space-x-4 pr-2">
7:55:58 PM [vite-plugin-svelte] /build/source/src/lib/components/channel/Messages/Message/ReactionPicker.svelte:14:11 ReactionPicker has unused export property 'user'. If it is for external reference only, please consider using `export const user`
12: export let side = "top";
13: export let align = "start";
14: export let user = null;
               ^
15: let show = false;
16: let emojis = emojiShortCodes;
7:56:10 PM [vite-plugin-svelte] /build/source/src/lib/components/chat/Messages/Markdown/AlertRenderer.svelte:54:11 AlertRenderer has unused export property 'token'. If it is for external reference only, please consider using `export const token`
52: import ArrowRightCircle from "$lib/components/icons/ArrowRightCircle.svelte";
53: import MarkdownTokens from "./MarkdownTokens.svelte";
54: export let token;
               ^
55: export let alert;
56: export let id = "";
7:56:11 PM [vite-plugin-svelte] /build/source/src/lib/components/icons/ArrowTurnDownRight.svelte:2:11 ArrowTurnDownRight has unused export property 'strokeWidth'. If it is for external reference only, please consider using `export const strokeWidth`
1: <script lang="ts">export let className = "size-4";
2: export let strokeWidth = "1.5";
              ^
3: </script>
4:
/nix/store/bvk0z6s7n7a2qwz85l3glbz6xkz9yyyd-npm-build-hook/nix-support/setup-hook: line 3:   743 Killed                  npm run ${npmWorkspace+--workspace=$npmWorkspace} "$npmBuildScript" $npmBuildFlags "${npmBuildFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"

ERROR: `npm build` failed

Here are a few things you can try, depending on the error:
1. Make sure your build script (build) exists
  If there is none, set `dontNpmBuild = true`.
2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
  See https://github.com/webpack/webpack/issues/14532 for more information.

error: builder for '/nix/store/23aairlg2dqyz1h5qcad0rclzbjrb24p-open-webui-frontend-0.6.16.drv' failed with exit code 1
```
This sounds the most problematic:

7:55:37 PM [vite-plugin-svelte] /build/source/src/routes/(app)/notes/+page.svelte:53:9 'showArchivedChats' is not defined
```svelte
51:               on:show={(e) => {
52:                 if (e.detail === 'archived-chat') {
53:                   showArchivedChats.set(true);
                      ^
54:                 }
55:               }}
```
Unfortunately the output does not make distinction between warnings and errors, and it is unclear what exactly is treated as error.
