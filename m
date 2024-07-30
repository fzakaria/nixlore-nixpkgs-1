From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: use unpacked packages in store
Date: Tue, 30 Jul 2024 13:03:06 +0000
Message-ID: <327651.c2258300752@nixpkgs.nixlore.dev>
In-Reply-To: <327651@nixpkgs.nixlore.dev>
References: <327651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327651#issuecomment-2258300752
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually breaking some tests, like `nexusmods-app.tests.help`:

```
Unhandled exception. System.IO.FileNotFoundException: Could not load file or assembly 'Microsoft.Extensions.Hosting.Abstractions, Version=8.0.0.0, Culture=neutral, PublicKeyToken=adb9793829ddae60'. The system cannot find the file specified.

File name: 'Microsoft.Extensions.Hosting.Abstractions, Version=8.0.0.0, Culture=neutral, PublicKeyToken=adb9793829ddae60'
/build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 1:     5 Aborted                 (core dumped) /nix/store/riv0cmlbvkfydvglbgcc5iip6fdhjnm7-nexusmods-app-0.4.1/bin/NexusMods.App --help
```

Working on that now.
