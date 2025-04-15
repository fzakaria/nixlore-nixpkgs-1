From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naps2: 7.4.3 -> 7.5.3 and use non-EOL dotnet
Date: Tue, 15 Apr 2025 12:31:28 +0000
Message-ID: <378332.c2804896598@nixpkgs.nixlore.dev>
In-Reply-To: <378332@nixpkgs.nixlore.dev>
References: <378332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378332#issuecomment-2804896598
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds .net 6.0 runtime (and app host) to deps.json, so it's not really removing the EOL dependency.  It's probably not publishing anything with that runtime, but I don't understand why it's needed:

```
Executing dotnetConfigureHook
  Determining projects to restore...
/build/source/NAPS2.Images/NAPS2.Images.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-x64 with version (= 6.0.36) [/build/source/NAPS2.App.Gtk/NAPS2.App.Gtk.csproj]
```

I would have thought it would only need the ref package.
