From: "OleMussmann" <OleMussmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Logseq window turns blank after launch
Date: Tue, 31 Oct 2023 07:32:59 +0000
Message-ID: <264531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264531
X-GitHub-Login: OleMussmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A few seconds after starting Logseq the application window turns blank. Even closing the window does not work anymore, only CTRL+C'ing a few times in the terminal where it launched from finally kills it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Logseq
2. Wait

### Additional context
Using the troubled combination of GNOME, Wayland, Nvidia.

### Notify maintainers
@kilianar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 > nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.59, NixOS, 23.05 (Stoat), 23.05.20231024.04f431f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
### Log
```
(rsapi) init loggers
08:22:15.470 › Logseq App(0.9.6) Starting... 
08:22:15.475 › restore proxy settings {:type "system"}
08:22:15.475 › set proxy to {:type "system"}
[8891:1031/082215.566660:ERROR:gbm_wrapper.cc(253)] Failed to export buffer to dma_buf: No such file or directory (2)
[8891:1031/082215.566990:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= RGBA_8888 and usage=SCANOUT
[8891:1031/082215.567127:ERROR:gbm_wrapper.cc(253)] Failed to export buffer to dma_buf: No such file or directory (2)
[8891:1031/082215.567152:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= RGBA_8888 and usage=GPU_READ
[8891:1031/082215.567303:ERROR:shared_image_factory.cc(751)] CreateSharedImage: could not create backing.
[8891:1031/082215.567444:ERROR:shared_image_factory.cc(604)] DestroySharedImage: Could not find shared image mailbox
[8891:1031/082215.567492:ERROR:gpu_service_impl.cc(1054)] Exiting GPU process because some drivers can't recover from errors. GPU process will restart shortly.
[8739:1031/082215.570562:ERROR:gpu_process_host.cc(957)] GPU process exited unexpectedly: exit_code=8704
[8973:1031/082215.630572:ERROR:gbm_wrapper.cc(253)] Failed to export buffer to dma_buf: No such file or directory (2)
[8973:1031/082215.630616:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= RGBA_8888 and usage=SCANOUT
[8973:1031/082215.630732:ERROR:gbm_wrapper.cc(253)] Failed to export buffer to dma_buf: No such file or directory (2)
[8973:1031/082215.630752:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= RGBA_8888 and usage=GPU_READ
[8973:1031/082215.630773:ERROR:shared_image_factory.cc(751)] CreateSharedImage: could not create backing.
[8973:1031/082215.630788:ERROR:shared_image_factory.cc(604)] DestroySharedImage: Could not find shared image mailbox
[8973:1031/082215.630830:ERROR:gpu_service_impl.cc(1054)] Exiting GPU process because some drivers can't recover from errors. GPU process will restart shortly.
[8739:1031/082215.633415:ERROR:gpu_process_host.cc(957)] GPU process exited unexpectedly: exit_code=8704
[9005:1031/082215.680613:ERROR:gbm_wrapper.cc(253)] Failed to export buffer to dma_buf: No such file or directory (2)
[9005:1031/082215.680662:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= RGBA_8888 and usage=SCANOUT
[9005:1031/082215.680762:ERROR:gbm_wrapper.cc(253)] Failed to export buffer to dma_buf: No such file or directory (2)
[9005:1031/082215.680781:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= RGBA_8888 and usage=GPU_READ
[9005:1031/082215.680796:ERROR:shared_image_factory.cc(751)] CreateSharedImage: could not create backing.
[9005:1031/082215.680811:ERROR:shared_image_factory.cc(604)] DestroySharedImage: Could not find shared image mailbox
[9005:1031/082215.680842:ERROR:gpu_service_impl.cc(1054)] Exiting GPU process because some drivers can't recover from errors. GPU process will restart shortly.
[8739:1031/082215.683589:ERROR:gpu_process_host.cc(957)] GPU process exited unexpectedly: exit_code=8704
08:22:16.585 › :electron.handler/watch-dir {:path "/home/ole/.logseq/config"}
08:22:16.684 › Error: libstdc++.so.6: cannot open shared object file: No such file or directory: local
08:22:16.684 › IPC error:  {:event #object[Event [object Object]], :args #js ["transact-blocks" "local" #js {:blocks-to-remove-set #js [], :blocks-to-add #js [#js {:id 20, :uuid "6540ab28-84b9-49c1-af16-bb5ddcd41be1", :page 19, :content "---\ntitle: how to take dummy notes?\n---\n\n"} #js {:id 21, :uuid "5f713e91-8a3c-4b04-a33a-c39482428e2d", :page 19, :content "hello, i'm a block!\nid:: 5f713e91-8a3c-4b04-a33a-c39482428e2d"} #js {:id 22, :uuid "6540ab28-fc89-4606-b698-1cdf42c19b6e", :page 19, :content "i'm a child block!"} #js {:id 23, :uuid "6540ab28-dd4b-445a-9837-dc5191e927d6", :page 19, :content "i'm another child block!"} #js {:id 24, :uuid "5f713ea8-8cba-403d-ac00-9964b1ec7190", :page 19, :content "hey, i'm another block!\nid:: 5f713ea8-8cba-403d-ac00-9964b1ec7190"}]}]} Error: ENOENT: no such file or directory, unlink '/home/ole/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1808:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14451:316)
    at $electron$search$upsert_blocks_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14534:3)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15419:63
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:9487:178)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15988:76
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:89549)
    at WebContents.emit (node:events:513:28)
08:22:16.686 › Error: libstdc++.so.6: cannot open shared object file: No such file or directory: local
08:22:16.686 › IPC error:  {:event #object[Event [object Object]], :args #js ["transact-pages" "local" #js {:pages-to-remove-set #js [], :pages-to-add #js [#js {:id 19, :uuid "6540ab28-10f2-4e8d-a027-3aa7cb5736a6", :content "$pfts_f6ld>$ how to take dummy notes? $<pfts_f6ld$ ---\ntitle: how to take dummy notes?\n---\n\n- hello, i'm a block!\n:properties:\n:id: 5f713e91-8a3c-4b04-a33a-c39482428e2d\n:end:\n    - i'm a child block!\n    - i'm another child block!\n- hey, i'm another block!\n:properties:\n:id: 5f713ea8-8cba-403d-ac00-9964b1ec7190\n:end:\n"}]}]} Error: ENOENT: no such file or directory, unlink '/home/ole/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1808:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14451:316)
    at $electron$search$upsert_pages_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14508:3)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15432:62
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:9487:178)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15988:76
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:89549)
    at WebContents.emit (node:events:513:28)
08:22:16.722 › Error: libstdc++.so.6: cannot open shared object file: No such file or directory: local
08:22:16.723 › IPC error:  {:event #object[Event [object Object]], :args #js ["transact-blocks" "local" #js {:blocks-to-remove-set #js [], :blocks-to-add #js [#js {:id 32, :uuid "6540ab28-f6db-4d97-86fa-3d5193897b58", :page 27, :content "you can also download our desktop app at https://github.com/logseq/logseq/releases"} #js {:id 33, :uuid "6540ab28-3313-453a-a188-ab9eecf20791", :page 27, :content "yes, type `/` and pick your favorite todo keyword or priority (a/b/c)."} #js {:id 34, :uuid "6540ab28-a068-4338-9893-018c9074fc98", :page 27, :content "that's it! you can create more bullets or open a local directory to import some notes now!"} #js {:id 35, :uuid "6540ab28-8ab9-426f-83f4-3af8f79a8e6c", :page 27, :content "1. let's create a page called [[how to take dummy notes?]]. you can click it to go to that page, or you can `shift+click` to open it in the right sidebar! now you should see both _linked references_ and _unlinked references_."} #js {:id 36, :uuid "6540ab28-c35e-48fb-8ddd-248d3c499ed1", :page 27, :content "4. do you support tasks like todo/doing/done and priorities?"} #js {:id 37, :uuid "6540ab28-fe98-42ab-acfc-1d7a2ac00939", :page 27, :content "canceled [#c] write a page with more than 1000 blocks"} #js {:id 38, :uuid "6540ab28-dbb6-423e-ab93-6f02df9b3c49", :page 27, :content "3. do you support tags?"} #js {:id 39, :uuid "6540ab28-f548-46a5-80d3-d8e73af40b2f", :page 27, :content "here are some tips that might be useful.\n#+begin_tip\nclick to edit any block.\ntype `enter` to create a new block.\ntype `shift+enter` to create a new line.\ntype `/` to show all the commands.\n#+end_tip"} #js {:id 40, :uuid "6540ab28-7530-4709-97c8-2aadd8ed756c", :page 27, :content "now [#a] a dummy tutorial on \"how to take dummy notes?\""} #js {:id 41, :uuid "6540ab28-2275-4476-983d-11eedc50e793", :page 27, :content "## hi, welcome to logseq!"} #js {:id 42, :uuid "6540ab28-39b5-4536-b119-1d06e3843c80", :page 27, :content "this is a 3 minute tutorial on how to use logseq. let's get started!"} #js {:id 43, :uuid "6540ab28-20c8-42fc-8499-5d0b380070f5", :page 27, :content "((5f713e91-8a3c-4b04-a33a-c39482428e2d)) : this is a block reference."} #js {:id 44, :uuid "6540ab28-97fe-4382-afd9-a2555aaf1b3e", :page 27, :content "done create a page"} #js {:id 45, :uuid "6540ab28-f061-4b51-95fe-e513cc0bd683", :page 27, :content "((5f713ea8-8cba-403d-ac00-9964b1ec7190)) : this is another block reference."} #js {:id 28, :uuid "6540ab28-c51f-4101-81b3-91e86ac0ecfa", :page 27, :content "logseq is a _privacy-first_, [open-source](https://github.com/logseq/logseq) platform for _knowledge_ management and collaboration."} #js {:id 29, :uuid "6540ab28-13a2-4da5-985a-8bc5781ab8fa", :page 27, :content "of course, this is a #dummy tag."} #js {:id 30, :uuid "6540ab28-2b12-4881-a14d-d2dc3dd88982", :page 27, :content "later [#a] check out this awesome video by [:a {:href \"https://twitter.com/shuomi3\" :target \"_blank\"} \"@shuomi3\"] on how to use logseq to take notes and organize your life!\n    {{youtube https://www.youtube.com/watch?v=bhhff0p9a80&ab_channel=shuomi}}"} #js {:id 31, :uuid "6540ab28-86cf-4f63-a861-649d31036842", :page 27, :content "2. let's reference some blocks on [[how to take dummy notes?]], you can `shift+click` any block reference to open it in the right sidebar. try making\nsome changes on the right sidebar, those referenced blocks will be changed too!"}]}]} Error: ENOENT: no such file or directory, unlink '/home/ole/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1808:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14451:316)
    at $electron$search$upsert_blocks_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14534:3)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15419:63
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:9487:178)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15988:76
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:89549)
    at WebContents.emit (node:events:513:28)
08:22:16.724 › Error: libstdc++.so.6: cannot open shared object file: No such file or directory: local
08:22:16.724 › IPC error:  {:event #object[Event [object Object]], :args #js ["transact-pages" "local" #js {:pages-to-remove-set #js [], :pages-to-add #js [#js {:id 27, :uuid "6540ab28-a22b-4afc-a511-5c416c16dd09", :content "$pfts_f6ld>$ oct 31st, 2023 $<pfts_f6ld$ ## hi, welcome to logseq!\n- logseq is a _privacy-first_, [open-source](https://github.com/logseq/logseq) platform for _knowledge_ management and collaboration.\n- this is a 3 minute tutorial on how to use logseq. let's get started!\n- here are some tips that might be useful.\n#+begin_tip\nclick to edit any block.\ntype `enter` to create a new block.\ntype `shift+enter` to create a new line.\ntype `/` to show all the commands.\n#+end_tip\n- 1. let's create a page called [[how to take dummy notes?]]. you can click it to go to that page, or you can `shift+click` to open it in the right sidebar! now you should see both _linked references_ and _unlinked references_.\n- 2. let's reference some blocks on [[how to take dummy notes?]], you can `shift+click` any block reference to open it in the right sidebar. try making\nsome changes on the right sidebar, those referenced blocks will be changed too!\n    - ((5f713e91-8a3c-4b04-a33a-c39482428e2d)) : this is a block reference.\n    - ((5f713ea8-8cba-403d-ac00-9964b1ec7190)) : this is another block reference.\n- 3. do you support tags?\n    - of course, this is a #dummy tag.\n- 4. do you support tasks like todo/doing/done and priorities?\n    - yes, type `/` and pick your favorite todo keyword or priority (a/b/c).\n    - now [#a] a dummy tutorial on \"how to take dummy notes?\"\n    - later [#a] check out this awesome video by [:a {:href \"https://twitter.com/shuomi3\" :target \"_blank\"} \"@shuomi3\"] on how to use logseq to take notes and organize your life!\n    {{youtube https://www.youtube.com/watch?v=bhhff0p9a80&ab_channel=shuomi}}\n\n    - done create a page\n    - canceled [#c] write a page with more than 1000 blocks\n- that's it! you can create more bullets or open a local directory to import some notes now!\n- you can also download our desktop app at https://github.com/logseq/logseq/releases\n"}]}]} Error: ENOENT: no such file or directory, unlink '/home/ole/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1808:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14451:316)
    at $electron$search$upsert_pages_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14508:3)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15432:62
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:9487:178)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15988:76
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:89549)
    at WebContents.emit (node:events:513:28)
08:22:16.830 › Error: libstdc++.so.6: cannot open shared object file: No such file or directory: local
08:22:16.830 › IPC error:  {:event #object[Event [object Object]], :args #js ["transact-pages" "local" #js {:pages-to-remove-set #js [], :pages-to-add #js [#js {:id 12, :uuid "6540ab28-37ba-4064-980a-24841b2c70a3", :content "$pfts_f6ld>$ contents $<pfts_f6ld$ -"}]}]} Error: ENOENT: no such file or directory, unlink '/home/ole/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1808:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14451:316)
    at $electron$search$upsert_pages_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14508:3)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15432:62
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:9487:178)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15988:76
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:89549)
    at WebContents.emit (node:events:513:28)
08:22:16.851 › Error: libstdc++.so.6: cannot open shared object file: No such file or directory: local
08:22:16.852 › IPC error:  {:event #object[Event [object Object]], :args #js ["transact-blocks" "local" #js {:blocks-to-remove-set #js [], :blocks-to-add #js [#js {:id 64, :uuid "6540ab28-ada0-489b-9509-2d87896b7edb", :page 50, :content "yes, type `/` and pick your favorite todo keyword or priority (a/b/c)."} #js {:id 65, :uuid "6540ab28-7c28-493c-acc8-60c4ccf2a004", :page 50, :content "of course, this is a #dummy tag."} #js {:id 66, :uuid "6540ab28-a2ea-455e-a6ff-d1f83c96b197", :page 50, :content "this is a 3 minute tutorial on how to use logseq. let's get started!"} #js {:id 67, :uuid "6540ab28-ccf8-4ecf-941b-643b9843c84c", :page 50, :content "## hi, welcome to logseq!"} #js {:id 68, :uuid "6540ab28-cefb-4967-b426-553ce0eeaf6b", :page 50, :content "done create a page"} #js {:id 51, :uuid "6540ab28-4ae7-4014-86dc-1b9cf66a6299", :page 50, :content "3. do you support tags?"} #js {:id 52, :uuid "6540ab28-9fc1-4e37-b377-d0ef86f43bdb", :page 50, :content "4. do you support tasks like todo/doing/done and priorities?"} #js {:id 53, :uuid "6540ab28-f204-42b7-8e2f-cee83be0904b", :page 50, :content "later [#a] check out this awesome video by [:a {:href \"https://twitter.com/shuomi3\" :target \"_blank\"} \"@shuomi3\"] on how to use logseq to take notes and organize your life!\n    {{youtube https://www.youtube.com/watch?v=bhhff0p9a80&ab_channel=shuomi}}"} #js {:id 54, :uuid "6540ab28-4070-408b-bc48-313504438dfd", :page 50, :content "1. let's create a page called [[how to take dummy notes?]]. you can click it to go to that page, or you can `shift+click` to open it in the right sidebar! now you should see both _linked references_ and _unlinked references_."} #js {:id 55, :uuid "6540ab28-e3c0-4467-907c-d9b7dd1f2888", :page 50, :content "here are some tips that might be useful.\n#+begin_tip\nclick to edit any block.\ntype `enter` to create a new block.\ntype `shift+enter` to create a new line.\ntype `/` to show all the commands.\n#+end_tip"} #js {:id 56, :uuid "6540ab28-7c86-4924-9b16-ff0f44d40991", :page 50, :content "logseq is a _privacy-first_, [open-source](https://github.com/logseq/logseq) platform for _knowledge_ management and collaboration."} #js {:id 57, :uuid "6540ab28-b45f-42d4-b70f-241dcf532ed2", :page 50, :content "((5f713e91-8a3c-4b04-a33a-c39482428e2d)) : this is a block reference."} #js {:id 58, :uuid "6540ab28-7c20-4b1f-b0ee-781162437180", :page 50, :content "2. let's reference some blocks on [[how to take dummy notes?]], you can `shift+click` any block reference to open it in the right sidebar. try making\nsome changes on the right sidebar, those referenced blocks will be changed too!"} #js {:id 59, :uuid "6540ab28-77ee-4052-993d-646e5e45470f", :page 50, :content "now [#a] a dummy tutorial on \"how to take dummy notes?\""} #js {:id 60, :uuid "6540ab28-0635-4d12-b7dd-16fc9851704b", :page 50, :content "((5f713ea8-8cba-403d-ac00-9964b1ec7190)) : this is another block reference."} #js {:id 61, :uuid "6540ab28-0566-48ea-9b49-6b559f9b5fab", :page 50, :content "that's it! you can create more bullets or open a local directory to import some notes now!"} #js {:id 62, :uuid "6540ab28-9ef5-4ac8-981a-d47caed9f7a8", :page 50, :content "canceled [#c] write a page with more than 1000 blocks"} #js {:id 63, :uuid "6540ab28-b0ba-4a43-8714-4ca9160764e0", :page 50, :content "you can also download our desktop app at https://github.com/logseq/logseq/releases"}]}]} Error: ENOENT: no such file or directory, unlink '/home/ole/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1808:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14451:316)
    at $electron$search$upsert_blocks_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14534:3)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15419:63
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:9487:178)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15988:76
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:89549)
    at WebContents.emit (node:events:513:28)
08:22:16.853 › Error: libstdc++.so.6: cannot open shared object file: No such file or directory: local
08:22:16.853 › IPC error:  {:event #object[Event [object Object]], :args #js ["transact-pages" "local" #js {:pages-to-remove-set #js [], :pages-to-add #js [#js {:id 50, :uuid "6540ab28-0a63-42ce-8c03-c842dee51b05", :content "$pfts_f6ld>$ oct 30th, 2023 $<pfts_f6ld$ ## hi, welcome to logseq!\n- logseq is a _privacy-first_, [open-source](https://github.com/logseq/logseq) platform for _knowledge_ management and collaboration.\n- this is a 3 minute tutorial on how to use logseq. let's get started!\n- here are some tips that might be useful.\n  #+begin_tip\n  click to edit any block.\n  type `enter` to create a new block.\n  type `shift+enter` to create a new line.\n  type `/` to show all the commands.\n  #+end_tip\n- 1. let's create a page called [[how to take dummy notes?]]. you can click it to go to that page, or you can `shift+click` to open it in the right sidebar! now you should see both _linked references_ and _unlinked references_.\n- 2. let's reference some blocks on [[how to take dummy notes?]], you can `shift+click` any block reference to open it in the right sidebar. try making\n  some changes on the right sidebar, those referenced blocks will be changed too!\n\t- ((5f713e91-8a3c-4b04-a33a-c39482428e2d)) : this is a block reference.\n\t- ((5f713ea8-8cba-403d-ac00-9964b1ec7190)) : this is another block reference.\n- 3. do you support tags?\n\t- of course, this is a #dummy tag.\n- 4. do you support tasks like todo/doing/done and priorities?\n\t- yes, type `/` and pick your favorite todo keyword or priority (a/b/c).\n\t- now [#a] a dummy tutorial on \"how to take dummy notes?\"\n\t- later [#a] check out this awesome video by [:a {:href \"https://twitter.com/shuomi3\" :target \"_blank\"} \"@shuomi3\"] on how to use logseq to take notes and organize your life!\n\t      {{youtube https://www.youtube.com/watch?v=bhhff0p9a80&ab_channel=shuomi}}\n\t- done create a page\n\t- canceled [#c] write a page with more than 1000 blocks\n- that's it! you can create more bullets or open a local directory to import some notes now!\n- you can also download our desktop app at https://github.com/logseq/logseq/releases"}]}]} Error: ENOENT: no such file or directory, unlink '/home/ole/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1808:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14451:316)
    at $electron$search$upsert_pages_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14508:3)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15432:62
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:9487:178)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15988:76
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:89549)
    at WebContents.emit (node:events:513:28)
08:22:17.604 › Error: libstdc++.so.6: cannot open shared object file: No such file or directory: local
08:22:17.604 › IPC error:  {:event #object[Event [object Object]], :args #js ["transact-pages" "local" #js {:pages-to-remove-set nil, :pages-to-add #js [#js {:id 19, :uuid "6540ab28-93bb-4e7e-9329-bbf3cb34637c", :content "$pfts_f6ld>$ how to take dummy notes? $<pfts_f6ld$ ---\ntitle: how to take dummy notes?\n---\n\n- hello, i'm a block!\n  id:: 5f713e91-8a3c-4b04-a33a-c39482428e2d\n\t- i'm a child block!\n\t- i'm another child block!\n- hey, i'm another block!\n  id:: 5f713ea8-8cba-403d-ac00-9964b1ec7190"}]}]} Error: ENOENT: no such file or directory, unlink '/home/ole/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1808:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14451:316)
    at $electron$search$upsert_pages_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14508:3)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15432:62
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:9487:178)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15988:76
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:89549)
    at WebContents.emit (node:events:513:28)
08:22:17.606 › Error: libstdc++.so.6: cannot open shared object file: No such file or directory: local
08:22:17.606 › IPC error:  {:event #object[Event [object Object]], :args #js ["transact-pages" "local" #js {:pages-to-remove-set nil, :pages-to-add #js [#js {:id 27, :uuid "6540ab28-a22b-4afc-a511-5c416c16dd09", :content "$pfts_f6ld>$ oct 31st, 2023 $<pfts_f6ld$ ## hi, welcome to logseq!\n- logseq is a _privacy-first_, [open-source](https://github.com/logseq/logseq) platform for _knowledge_ management and collaboration.\n- this is a 3 minute tutorial on how to use logseq. let's get started!\n- here are some tips that might be useful.\n  #+begin_tip\n  click to edit any block.\n  type `enter` to create a new block.\n  type `shift+enter` to create a new line.\n  type `/` to show all the commands.\n  #+end_tip\n- 1. let's create a page called [[how to take dummy notes?]]. you can click it to go to that page, or you can `shift+click` to open it in the right sidebar! now you should see both _linked references_ and _unlinked references_.\n- 2. let's reference some blocks on [[how to take dummy notes?]], you can `shift+click` any block reference to open it in the right sidebar. try making\n  some changes on the right sidebar, those referenced blocks will be changed too!\n\t- ((5f713e91-8a3c-4b04-a33a-c39482428e2d)) : this is a block reference.\n\t- ((5f713ea8-8cba-403d-ac00-9964b1ec7190)) : this is another block reference.\n- 3. do you support tags?\n\t- of course, this is a #dummy tag.\n- 4. do you support tasks like todo/doing/done and priorities?\n\t- yes, type `/` and pick your favorite todo keyword or priority (a/b/c).\n\t- now [#a] a dummy tutorial on \"how to take dummy notes?\"\n\t- later [#a] check out this awesome video by [:a {:href \"https://twitter.com/shuomi3\" :target \"_blank\"} \"@shuomi3\"] on how to use logseq to take notes and organize your life!\n\t      {{youtube https://www.youtube.com/watch?v=bhhff0p9a80&ab_channel=shuomi}}\n\t- done create a page\n\t- canceled [#c] write a page with more than 1000 blocks\n- that's it! you can create more bullets or open a local directory to import some notes now!\n- you can also download our desktop app at https://github.com/logseq/logseq/releases"}]}]} Error: ENOENT: no such file or directory, unlink '/home/ole/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1808:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14451:316)
    at $electron$search$upsert_pages_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14508:3)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15432:62
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:9487:178)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15988:76
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:89549)
    at WebContents.emit (node:events:513:28)
08:22:18.477 › [Git] Error: Empty graph path
    at $electron$git$remove_dot_git_file_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14001:142)
    at $electron$git$init_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14014:3)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14052:68
    at Function.$G__103331__1$$ [as $cljs$core$IFn$_invoke$arity$1$] (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:4115:175)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:13070:80
08:22:20.477 › [Git] Error: Empty graph path
    at $electron$git$remove_dot_git_file_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14001:142)
    at $electron$git$init_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14014:3)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14052:68
    at Function.$G__103331__1$$ [as $cljs$core$IFn$_invoke$arity$1$] (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:4115:175)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:13070:80
Error sending from webFrameMain:  Error: Render frame was disposed before WebFrameMain could be accessed
    at WebFrameMain.send (node:electron/js2c/browser_init:2:94576)
    at WebContents.send (node:electron/js2c/browser_init:2:79721)
    at BrowserWindow.<anonymous> (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:16581:32)
    at BrowserWindow.emit (node:events:525:35)
Error sending from webFrameMain:  Error: Render frame was disposed before WebFrameMain could be accessed
    at WebFrameMain.send (node:electron/js2c/browser_init:2:94576)
    at WebContents.send (node:electron/js2c/browser_init:2:79721)
    at BrowserWindow.<anonymous> (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:16582:32)
    at BrowserWindow.emit (node:events:525:35)
^CError sending from webFrameMain:  Error: Render frame was disposed before WebFrameMain could be accessed
    at WebFrameMain.send (node:electron/js2c/browser_init:2:94576)
    at WebContents.send (node:electron/js2c/browser_init:2:79721)
    at BrowserWindow.<anonymous> (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:16581:32)
    at BrowserWindow.emit (node:events:525:35)
Error sending from webFrameMain:  Error: Render frame was disposed before WebFrameMain could be accessed
    at WebFrameMain.send (node:electron/js2c/browser_init:2:94576)
    at WebContents.send (node:electron/js2c/browser_init:2:79721)
    at BrowserWindow.<anonymous> (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:16582:32)
    at BrowserWindow.emit (node:events:525:35)

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264531
