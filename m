From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [BUG] buildDotnetModule fails to publish with `-p:PublishAot=true`
Date: Tue, 13 Feb 2024 05:16:52 +0000
Message-ID: <280923.c1940440085@nixpkgs.nixlore.dev>
In-Reply-To: <280923@nixpkgs.nixlore.dev>
References: <280923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280923#issuecomment-1940440085
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue still exists, as #267743 was never merged.

```
fsharpplay> /build/tmp.6VlXKrGn82/.nuget/packages/fsharp.core/8.0.101/lib/netstandard2.1/FSharp.Core.dll : warning IL3053: Assembly 'FSharp.Core' produced AOT analysis warnings. [/build/j24rjwk5qbi969kxj17707zx0gjjvnvj-source/fsharpaot.fsproj]
fsharpplay> /build/tmp.6VlXKrGn82/.nuget/packages/fsharp.core/8.0.101/lib/netstandard2.1/FSharp.Core.dll : warning IL2104: Assembly 'FSharp.Core' produced trim warnings. For more information see https://aka.ms/dotnet-illink/libraries [/build/j24rjwk5qbi969kxj17707zx0gjjvnvj-source/fsharpaot.fsproj]
fsharpplay> EXEC : error : Unable to load shared library 'jitinterface_x64' or one of its dependencies. In order to help diagnose loading problems, consider using a tool like strace. If you're using glibc, consider setting the LD_DEBUG environment variable: [/build/j24rjwk5qbi969kxj17707zx0gjjvnvj-source/fsharpaot.fsproj]
fsharpplay>   jitinterface_x64.so: cannot open shared object file: No such file or directory
fsharpplay>   libjitinterface_x64.so: cannot open shared object file: No such file or directory
fsharpplay>   jitinterface_x64: cannot open shared object file: No such file or directory
fsharpplay>   libjitinterface_x64: cannot open shared object file: No such file or directory
fsharpplay>   System.DllNotFoundException: Unable to load shared library 'jitinterface_x64' or one of its dependencies. In order to help diagnose loading problems, consider using a tool like strace. If you're using glibc, consider setting the LD_DEBUG environment variable:
```
