From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Wed, 04 Sep 2024 19:59:27 +0000
Message-ID: <285941.c2329865561@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2329865561
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
godot4-mono> /build/source/modules/mono/glue/GodotSharp/GodotPlugins/GodotPlugins.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 6.0.31) [/build/source/modules/mono/glue/GodotSharp/
GodotSharp.sln]                                                                                                                                                                                                               
godot4-mono> /build/source/modules/mono/glue/GodotSharp/GodotPlugins/GodotPlugins.csproj : error NU1102:   - Found 1 version(s) in godot4-mono-deps [ Nearest version: 6.0.32 ] [/build/source/modules/mono/glue/GodotSharp/Go
dotSharp.sln]                                                                                                                                                                                                                 
```

This is sort of expected when building net6.0 from SDK 7/8, because SDK 7/8 might have 6.0.31 hardcoded, but SDK 6 in nupkgs supplies 6.0.32.

Still, when you run fetch-deps on this package, it should put 6.0.31 in the lock file, so I'm not sure what's up there.
