From: "georgewhewell" <georgewhewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add Darwin support, bump to 0.45.8
Date: Fri, 31 Jan 2025 04:56:08 +0000
Message-ID: <374944.c2626300643@nixpkgs.nixlore.dev>
In-Reply-To: <374944@nixpkgs.nixlore.dev>
References: <374944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374944#issuecomment-2626300643
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw i tested this PR on darwin, i am using https://github.com/hraban/mac-app-util, and it crashes during rebuild:
```
Unhandled SIMPLE-ERROR in thread #<SB-THREAD:THREAD tid=259 "main thread" RUNNING
                                    {7004B60143}>:
  Path /nix/store/vs0yyzb9arqhr1ark9ilmgyhaax3y6h5-cursor-0.45.6/Applications/Cursor.app/ does not appear to be a Mac app (missing Info.plist)
```
indeed, `Applications/Cursor.app` does not open:

https://github.com/user-attachments/assets/8432d655-05cc-46d4-aaed-9e269ee6ce81

actually, the app is located at `[...]/Applications/Cursor.app/Cursor.app` and `open /nix/store/vs0yyzb9arqhr1ark9ilmgyhaax3y6h5-cursor-0.45.6/Applications/Cursor.app/Cursor.app
` works fine. i'm not very familiar with how apps are packaged on macos, so maybe i missed something, but i think other macos apps are not packaged like this in nix (double `.app`) and work fine with `mac-app-util`
