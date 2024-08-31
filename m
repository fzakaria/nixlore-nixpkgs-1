From: "dr460nf1r3" <dr460nf1r3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Sat, 31 Aug 2024 14:48:36 +0000
Message-ID: <285941.c2322921920@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2322921920
X-GitHub-Login: dr460nf1r3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently trying to package this in my flake, with a `4.3-stable` tag as the source. It all works well until the .NET assemblies are generated. 

I ran `make-deps.sh` to have an up-to-date version of the `deps.nix` lockfile, which succeeded, and the `_nix` Nuget source is seemingly generated successfully as well.
~~~
godot4-mono> Running phase: createNugetDirs                                                                                                                                  
godot4-mono> The template "NuGet Config" was created successfully.                                                                                                           
godot4-mono> Processing post-creation actions...                                                                                                                             
godot4-mono> Package source with Name: nuget disabled successfully.                                                                                                          
godot4-mono> Package source with Name: _nix added successfully.                                                                                                              
godot4-mono> Running phase: unpackPhase                                                                                                                                      
godot4-mono> unpacking source archive /nix/store/gafq6151pc62pdymx8aw5i4d977phsf6-source                            
godot4-mono> source root is source                                                                                                                                           
godot4-mono> Running phase: patchPhase                                                                                                                                       
godot4-mono> Running phase: configureNuget                                                                                                                                   
godot4-mono> Running phase: updateAutotoolsGnuConfigScriptsPhase                                                                                                             
godot4-mono> Running phase: configurePhase                                                                                                                                   
godot4-mono> no configure script, doing nothing                                                                                                                              
godot4-mono> Setting up buildhome.                                                                                                                                           
godot4-mono> Configuring NuGet.                                                                                                                                              
godot4-mono> Running phase: buildPhase                                                                                                                                       
godot4-mono> Starting Build                                                                                                                                                  
godot4-mono> scons: Reading SConscript files ...                                                                                                                             
godot4-mono> Auto-detected 32 CPU cores available for build parallelism. Using 31 cores by default. You can override it with the -j argument.
godot4-mono> Building for platform "linuxbsd", architecture "x86_64", target "editor".                                        
godot4-mono> Using custom build name: 'nixpkgs'.                                                                                                                             
[1/0/1 built] building godot4-mono-4.3-stable (buildPhase)                                                                                                                   
godot4-mono> Checking for C header file mntent.h... yes                                                                                                                      
godot4-mono> scons: done reading SConscript files.                                                                                                                           
godot4-mono> scons: Building targets ...  
~~~
Then it fails at this stage: 
~~~
godot4-mono> Building C#/.NET Assemblies                                                                                                                                     
godot4-mono> Using custom build name: 'nixpkgs'.                                                                                                                                                                              
godot4-mono> Running MSBuild:  /nix/store/1nmjsx4wkr7braiz5spq84b1ibvvz2jb-dotnet-sdk-8.0.303/bin/dotnet msbuild /build/source/modules/mono/glue/GodotSharp/GodotSharp.sln /restore /t:Build /p:Configuration=Debug /p:NoWarn=
1591                                                                                                                                                                                                                          
godot4-mono> MSBuild version 17.10.4+10fbfbf2e for .NET                                                                                                                      
godot4-mono>   Determining projects to restore...                                                                                                                                                                             
godot4-mono> /build/source/modules/mono/glue/GodotSharp/GodotSharp/GodotSharp.csproj : error NU1101: Unable to find package ReflectionAnalyzers. No packages exist with this id in source(s): _nix [/build/source/modules/mono
/glue/GodotSharp/GodotSharp.sln]                                                                                                                                                                                              
godot4-mono> /build/source/modules/mono/glue/GodotSharp/GodotPlugins/GodotPlugins.csproj : error NU1101: Unable to find package Microsoft.NETCore.App.Ref. No packages exist with this id in source(s): _nix [/build/source/mo
dules/mono/glue/GodotSharp/GodotSharp.sln]                                                                                                                                                                                    
godot4-mono> /build/source/modules/mono/glue/GodotSharp/Godot.SourceGenerators.Internal/Godot.SourceGenerators.Internal.csproj : error NU1101: Unable to find package NETStandard.Library. No packages exist with this id in s
ource(s): _nix [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]                                                                                                                                                    
godot4-mono> /build/source/modules/mono/glue/GodotSharp/GodotSharpEditor/GodotSharpEditor.csproj : error NU1101: Unable to find package Microsoft.NETCore.App.Ref. No packages exist with this id in source(s): _nix [/build/s
ource/modules/mono/glue/GodotSharp/GodotSharp.sln]                                                                                                                                                                            
godot4-mono> /build/source/modules/mono/glue/GodotSharp/GodotPlugins/GodotPlugins.csproj : error NU1101: Unable to find package Microsoft.AspNetCore.App.Ref. No packages exist with this id in source(s): _nix [/build/source
/modules/mono/glue/GodotSharp/GodotSharp.sln]                                                                                                                                                                                 
godot4-mono> /build/source/modules/mono/glue/GodotSharp/Godot.SourceGenerators.Internal/Godot.SourceGenerators.Internal.csproj : error NU1101: Unable to find package Microsoft.CodeAnalysis.CSharp. No packages exist with th
is id in source(s): _nix [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]                                                                                                                                          
godot4-mono> /build/source/modules/mono/glue/GodotSharp/GodotSharpEditor/GodotSharpEditor.csproj : error NU1101: Unable to find package Microsoft.AspNetCore.App.Ref. No packages exist with this id in source(s): _nix [/buil
d/source/modules/mono/glue/GodotSharp/GodotSharp.sln]                                                                                                                        
godot4-mono> /build/source/modules/mono/glue/GodotSharp/Godot.SourceGenerators.Internal/Godot.SourceGenerators.Internal.csproj : error NU1101: Unable to find package Microsoft.CodeAnalysis.Analyzers. No packages exist with
 this id in source(s): _nix [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]                                                                                      
godot4-mono> /build/source/modules/mono/glue/GodotSharp/GodotSharp/GodotSharp.csproj : error NU1101: Unable to find package Microsoft.NETCore.App.Ref. No packages exist with this id in source(s): _nix [/build/source/module
s/mono/glue/GodotSharp/GodotSharp.sln]                                                                                                                                                            
godot4-mono> /build/source/modules/mono/glue/GodotSharp/GodotSharp/GodotSharp.csproj : error NU1101: Unable to find package Microsoft.AspNetCore.App.Ref. No packages exist with this id in source(s): _nix [/build/source/mod
ules/mono/glue/GodotSharp/GodotSharp.sln]                                                                                                                                                                                     
godot4-mono>   Failed to restore /build/source/modules/mono/glue/GodotSharp/GodotSharp/GodotSharp.csproj (in 57 ms).                                                         
godot4-mono>   Failed to restore /build/source/modules/mono/glue/GodotSharp/GodotSharpEditor/GodotSharpEditor.csproj (in 58 ms).                                                                                              
godot4-mono>   Failed to restore /build/source/modules/mono/glue/GodotSharp/Godot.SourceGenerators.Internal/Godot.SourceGenerators.Internal.csproj (in 57 ms).               
godot4-mono>   Failed to restore /build/source/modules/mono/glue/GodotSharp/GodotPlugins/GodotPlugins.csproj (in 58 ms).                                                                                                      
error: builder for '/nix/store/hbndj1l8pjag52h30ig6k3lxhswg4688-godot4-mono-4.3-stable.drv' failed with exit code 1;                                                         
       last 10 log lines:                                                                                                                                                                                                     
       > /build/source/modules/mono/glue/GodotSharp/GodotPlugins/GodotPlugins.csproj : error NU1101: Unable to find package Microsoft.AspNetCore.App.Ref. No packages exist with this id in source(s): _nix [/build/source/mod
ules/mono/glue/GodotSharp/GodotSharp.sln]                                                                                                                                                                                     
       > /build/source/modules/mono/glue/GodotSharp/Godot.SourceGenerators.Internal/Godot.SourceGenerators.Internal.csproj : error NU1101: Unable to find package Microsoft.CodeAnalysis.CSharp. No packages exist with this i
d in source(s): _nix [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]                                                                                                                                              
       > /build/source/modules/mono/glue/GodotSharp/GodotSharpEditor/GodotSharpEditor.csproj : error NU1101: Unable to find package Microsoft.AspNetCore.App.Ref. No packages exist with this id in source(s): _nix [/build/so
urce/modules/mono/glue/GodotSharp/GodotSharp.sln]                                                                                                                                                 
       > /build/source/modules/mono/glue/GodotSharp/Godot.SourceGenerators.Internal/Godot.SourceGenerators.Internal.csproj : error NU1101: Unable to find package Microsoft.CodeAnalysis.Analyzers. No packages exist with thi
s id in source(s): _nix [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]                                                                                                               
       > /build/source/modules/mono/glue/GodotSharp/GodotSharp/GodotSharp.csproj : error NU1101: Unable to find package Microsoft.NETCore.App.Ref. No packages exist with this id in source(s): _nix [/build/source/modules/mo
no/glue/GodotSharp/GodotSharp.sln]                                                                                                                                                                                            
       > /build/source/modules/mono/glue/GodotSharp/GodotSharp/GodotSharp.csproj : error NU1101: Unable to find package Microsoft.AspNetCore.App.Ref. No packages exist with this id in source(s): _nix [/build/source/modules
/mono/glue/GodotSharp/GodotSharp.sln]                  
       >   Failed to restore /build/source/modules/mono/glue/GodotSharp/GodotSharp/GodotSharp.csproj (in 57 ms).                                                                                                              
       >   Failed to restore /build/source/modules/mono/glue/GodotSharp/GodotSharpEditor/GodotSharpEditor.csproj (in 58 ms).                                                                                                  
       >   Failed to restore /build/source/modules/mono/glue/GodotSharp/Godot.SourceGenerators.Internal/Godot.SourceGenerators.Internal.csproj (in 57 ms).                                                                    
       >   Failed to restore /build/source/modules/mono/glue/GodotSharp/GodotPlugins/GodotPlugins.csproj (in 58 ms).                                                                                                          
       For full logs, run 'nix log /nix/store/hbndj1l8pjag52h30ig6k3lxhswg4688-godot4-mono-4.3-stable.drv'.     
~~~

What kind of confuses me is the fact that there don't seem to be any downloads of the Nuget packages happening. It all finishes very quickly.

Any idea what might be going on here? All the relevant files can be found in my [flake](https://github.com/dr460nf1r3/dr460nixed/blob/main/packages/godot4-mono/default.nix) for reference, and the build log on Garnix [here](https://github.com/dr460nf1r3/dr460nixed/runs/29512570457).

Edit: using the `4.2.2` works perfectly fine. 
Edit 2: this seems to be related to different Nixpkgs revisions. I'm not sure whether [this one](https://github.com/NixOS/nixpkgs/pull/324526) is related to it, but 4.2.2 nix files also fail using the latest Nixpkgs.
Edit 3: I tried generating the lock file with the Nixpkgs commit previous to the above-mentioned PR being merged. Interestingly, the packages are now found, but don't match the required versions:

~~~
godot4-mono> Running MSBuild:  /nix/store/4apy5h1yk6f3fv1shy9wrns876f58pr7-dotnet-sdk-8.0.301/bin/dotnet msbuild /build/source/modules/mono/glue/GodotSharp/GodotSharp.sln /restore /t:Build /p:Configuration=Debug /p:NoWarn=
1591                                                                                                                                                                                                                          
godot4-mono> MSBuild version 17.10.4+10fbfbf2e for .NET                                                                                                                                                                       
godot4-mono>   Determining projects to restore...                                                                                                                                                                             
godot4-mono> /build/source/modules/mono/glue/GodotSharp/GodotPlugins/GodotPlugins.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 6.0.31) [/build/source/modules/mono/glue/GodotSharp/
GodotSharp.sln]                                                                                                                                                                                                               
godot4-mono> /build/source/modules/mono/glue/GodotSharp/GodotPlugins/GodotPlugins.csproj : error NU1102:   - Found 1 version(s) in godot4-mono-deps [ Nearest version: 6.0.32 ] [/build/source/modules/mono/glue/GodotSharp/Go
dotSharp.sln]                                                                                                                                                                                                                 
godot4-mono> /build/source/modules/mono/glue/GodotSharp/GodotSharpEditor/GodotSharpEditor.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 6.0.31) [/build/source/modules/mono/glue/God
otSharp/GodotSharp.sln]                                                                                                                                                                                                       
godot4-mono> /build/source/modules/mono/glue/GodotSharp/GodotSharpEditor/GodotSharpEditor.csproj : error NU1102:   - Found 1 version(s) in godot4-mono-deps [ Nearest version: 6.0.32 ] [/build/source/modules/mono/glue/Godot
Sharp/GodotSharp.sln]                                                                                                                                                                                                         
godot4-mono> /build/source/modules/mono/glue/GodotSharp/GodotPlugins/GodotPlugins.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 6.0.31) [/build/source/modules/mono/glue/GodotSha
rp/GodotSharp.sln]                                                                                                                                                                                                            
godot4-mono> /build/source/modules/mono/glue/GodotSharp/GodotPlugins/GodotPlugins.csproj : error NU1102:   - Found 1 version(s) in godot4-mono-deps [ Nearest version: 6.0.32 ] [/build/source/modules/mono/glue/GodotSharp/Go
dotSharp.sln]                                                                                                                                                                                                                 
godot4-mono> /build/source/modules/mono/glue/GodotSharp/GodotSharpEditor/GodotSharpEditor.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 6.0.31) [/build/source/modules/mono/glue/
GodotSharp/GodotSharp.sln]                                                                                                                                                                                                    
godot4-mono> /build/source/modules/mono/glue/GodotSharp/GodotSharpEditor/GodotSharpEditor.csproj : error NU1102:   - Found 1 version(s) in godot4-mono-deps [ Nearest version: 6.0.32 ] [/build/source/modules/mono/glue/Godot
Sharp/GodotSharp.sln]                                                                                                                                                                                                         
godot4-mono> /build/source/modules/mono/glue/GodotSharp/GodotSharp/GodotSharp.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 6.0.31) [/build/source/modules/mono/glue/GodotSharp/Godo
tSharp.sln]                                                                                                                                                                  
godot4-mono> /build/source/modules/mono/glue/GodotSharp/GodotSharp/GodotSharp.csproj : error NU1102:   - Found 1 version(s) in godot4-mono-deps [ Nearest version: 6.0.32 ] [/build/source/modules/mono/glue/GodotSharp/GodotS
harp.sln]                                                                                                                                                                    
godot4-mono> /build/source/modules/mono/glue/GodotSharp/GodotSharp/GodotSharp.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 6.0.31) [/build/source/modules/mono/glue/GodotSharp/G
odotSharp.sln]                                                                                                                                                               
godot4-mono> /build/source/modules/mono/glue/GodotSharp/GodotSharp/GodotSharp.csproj : error NU1102:   - Found 1 version(s) in godot4-mono-deps [ Nearest version: 6.0.32 ] [/build/source/modules/mono/glue/GodotSharp/GodotS
harp.sln]                                                                                                                                                                    
godot4-mono>   Failed to restore /build/source/modules/mono/glue/GodotSharp/GodotSharpEditor/GodotSharpEditor.csproj (in 82 ms).                                                                                              
godot4-mono>   Failed to restore /build/source/modules/mono/glue/GodotSharp/GodotSharp/GodotSharp.csproj (in 85 ms).                                                         
godot4-mono>   Failed to restore /build/source/modules/mono/glue/GodotSharp/GodotPlugins/GodotPlugins.csproj (in 82 ms).                                                                                                      
godot4-mono> /build/source/modules/mono/glue/GodotSharp/Godot.SourceGenerators.Internal/Godot.SourceGenerators.Internal.csproj : error NU1102: Unable to find package System.Runtime.CompilerServices.Unsafe with version (>= 
5.0.0) [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]                                                                                                           
godot4-mono> /build/source/modules/mono/glue/GodotSharp/Godot.SourceGenerators.Internal/Godot.SourceGenerators.Internal.csproj : error NU1102:   - Found 2 version(s) in godot4-mono-deps [ Nearest version: 4.7.1 ] [/build/s
ource/modules/mono/glue/GodotSharp/GodotSharp.sln]                                                                                                                           
godot4-mono> /build/source/modules/mono/glue/GodotSharp/Godot.SourceGenerators.Internal/Godot.SourceGenerators.Internal.csproj : error NU1101: Unable to find package System.Text.Encoding.CodePages. No packages exist with t
his id in source(s): godot4-mono-deps [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]                                                                            
godot4-mono> /build/source/modules/mono/glue/GodotSharp/Godot.SourceGenerators.Internal/Godot.SourceGenerators.Internal.csproj : error NU1101: Unable to find package System.Threading.Tasks.Extensions. No packages exist wit
h this id in source(s): godot4-mono-deps [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]           
godot4-mono>   Failed to restore /build/source/modules/mono/glue/GodotSharp/Godot.SourceGenerators.Internal/Godot.SourceGenerators.Internal.csproj (in 222 ms).
~~~

Can this be a regression in .NET packaging tools of some kind or am I doing something wrong? @Aleksanaa 🤔
