From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] librewolf-unwrapped: restore patch application
Date: Tue, 11 Mar 2025 11:47:19 +0000
Message-ID: <388153.c2713852002@nixpkgs.nixlore.dev>
In-Reply-To: <388153@nixpkgs.nixlore.dev>
References: <388153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388153#issuecomment-2713852002
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not seem to work with ESR only policies (SearchEngines). Is this one not supposed to be patched too? Or am I wrong? This is what I get in my console, using the same policies that worked on Firefox:
```
Search-one-offs::_rebuild() error: TypeError: engineInfo.engines is undefined
    willHide resource:///modules/SearchOneOffs.sys.mjs:159
[SearchOneOffs.sys.mjs:394:15](resource:///modules/SearchOneOffs.sys.mjs)
NS_ERROR_UNEXPECTED: Failed to get engine data from Remote Settings [SearchEngineSelector.sys.mjs:88](resource://gre/modules/SearchEngineSelector.sys.mjs)
Search-one-offs::_rebuild() error: TypeError: engineInfo.engines is undefined
    willHide resource:///modules/SearchOneOffs.sys.mjs:159
[SearchOneOffs.sys.mjs:394:15](resource:///modules/SearchOneOffs.sys.mjs)
NS_ERROR_UNEXPECTED: Failed to get engine data from Remote Settings [SearchEngineSelector.sys.mjs:88](resource://gre/modules/SearchEngineSelector.sys.mjs)
Search-one-offs::_rebuild() error: TypeError: engineInfo.engines is undefined
    willHide resource:///modules/SearchOneOffs.sys.mjs:159
[SearchOneOffs.sys.mjs:394:15](resource:///modules/SearchOneOffs.sys.mjs)
Search-one-offs::_rebuild() error: TypeError: engineInfo.engines is undefined
    willHide resource:///modules/SearchOneOffs.sys.mjs:159
[SearchOneOffs.sys.mjs:394:15](resource:///modules/SearchOneOffs.sys.mjs)
NS_ERROR_UNEXPECTED: Failed to get engine data from Remote Settings [SearchEngineSelector.sys.mjs:88](resource://gre/modules/SearchEngineSelector.sys.mjs)
Search-one-offs::_rebuild() error: TypeError: engineInfo.engines is undefined
    willHide resource:///modules/SearchOneOffs.sys.mjs:159
[SearchOneOffs.sys.mjs:394:15](resource:///modules/SearchOneOffs.sys.mjs)
NS_ERROR_UNEXPECTED: Failed to get engine data from Remote Settings [SearchEngineSelector.sys.mjs:88](resource://gre/modules/SearchEngineSelector.sys.mjs)
Search-one-offs::_rebuild() error: TypeError: engineInfo.engines is undefined
    willHide resource:///modules/SearchOneOffs.sys.mjs:159
[SearchOneOffs.sys.mjs:394:15](resource:///modules/SearchOneOffs.sys.mjs)
NS_ERROR_UNEXPECTED: Failed to get engine data from Remote Settings [SearchEngineSelector.sys.mjs:88](resource://gre/modules/SearchEngineSelector.sys.mjs)
Search-one-offs::_rebuild() error: TypeError: engineInfo.engines is undefined
    willHide resource:///modules/SearchOneOffs.sys.mjs:159
[SearchOneOffs.sys.mjs:394:15](resource:///modules/SearchOneOffs.sys.mjs)
NS_ERROR_UNEXPECTED: Failed to get engine data from Remote Settings [SearchEngineSelector.sys.mjs:88](resource://gre/modules/SearchEngineSelector.sys.mjs)
Search-one-offs::_rebuild() error: TypeError: engineInfo.engines is undefined
    willHide resource:///modules/SearchOneOffs.sys.mjs:159
[SearchOneOffs.sys.mjs:394:15](resource:///modules/SearchOneOffs.sys.mjs)
NS_ERROR_UNEXPECTED: Failed to get engine data from Remote Settings [SearchEngineSelector.sys.mjs:88](resource://gre/modules/SearchEngineSelector.sys.mjs)
Search-one-offs::_rebuild() error: TypeError: engineInfo.engines is undefined
    willHide resource:///modules/SearchOneOffs.sys.mjs:159
[SearchOneOffs.sys.mjs:394:15](resource:///modules/SearchOneOffs.sys.mjs)
NS_ERROR_UNEXPECTED: Failed to get engine data from Remote Settings [SearchEngineSelector.sys.mjs:88](resource://gre/modules/SearchEngineSelector.sys.mjs)
Search-one-offs::_rebuild() error: TypeError: engineInfo.engines is undefined
    willHide resource:///modules/SearchOneOffs.sys.mjs:159
[SearchOneOffs.sys.mjs:394:15](resource:///modules/SearchOneOffs.sys.mjs)
NS_ERROR_UNEXPECTED: Failed to get engine data from Remote Settings [SearchEngineSelector.sys.mjs:88](resource://gre/modules/SearchEngineSelector.sys.mjs)
Search-one-offs::_rebuild() error: TypeError: engineInfo.engines is undefined
    willHide resource:///modules/SearchOneOffs.sys.mjs:159
[SearchOneOffs.sys.mjs:394:15](resource:///modules/SearchOneOffs.sys.mjs)
Search-one-offs::_rebuild() error: TypeError: engineInfo.engines is undefined
    willHide resource:///modules/SearchOneOffs.sys.mjs:159
[SearchOneOffs.sys.mjs:394:15](resource:///modules/SearchOneOffs.sys.mjs)
NS_ERROR_UNEXPECTED: Failed to get engine data from Remote Settings [SearchEngineSelector.sys.mjs:88](resource://gre/modules/SearchEngineSelector.sys.mjs)
Error: SearchService failed while it was initializing. [SearchService.sys.mjs:1297:13](resource://gre/modules/SearchService.sys.mjs)
Could not record event:  NS_ERROR_XPC_JAVASCRIPT_ERROR_WITH_DETAILS: [JavaScript Error: "SearchService failed while it was initializing." {file: "resource://gre/modules/SearchService.sys.mjs" line: 1297}]'[JavaScript Error: "SearchService failed while it was initializing." {file: "resource://gre/modules/SearchService.sys.mjs" line: 1297}]' when calling method: [nsISearchService::defaultEngine]
    _recordSearchEngagementTelemetry resource:///modules/UrlbarController.sys.mjs:1127
    #internalRecord resource:///modules/UrlbarController.sys.mjs:1017
    record resource:///modules/UrlbarController.sys.mjs:925
    pickResult resource:///modules/UrlbarInput.sys.mjs:1401
    pickElement resource:///modules/UrlbarInput.sys.mjs:999
    handleNavigation resource:///modules/UrlbarInput.sys.mjs:765
    handleCommand resource:///modules/UrlbarInput.sys.mjs:702
    handleKeyNavigation resource:///modules/UrlbarController.sys.mjs:346
    _on_keydown resource:///modules/UrlbarInput.sys.mjs:4513
    maybeDeferEvent resource:///modules/UrlbarEventBufferer.sys.mjs:159
    _on_keydown resource:///modules/UrlbarInput.sys.mjs:4512
    handleEvent resource:///modules/UrlbarInput.sys.mjs:666
    ```
