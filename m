From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub, Attempt to free invalid pointer
Date: Tue, 19 Dec 2023 17:01:52 +0000
Message-ID: <275213.c1863151456@nixpkgs.nixlore.dev>
In-Reply-To: <275213@nixpkgs.nixlore.dev>
References: <275213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275213#issuecomment-1863151456
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hit a new fun errors when attempting to do some work. Unsure if this is a one off or not.
```
AssetDatabase: script compilation time: 0.023423s
Caught fatal signal - signo:11 code:1 errno:0 addr:0xffffffffffffffe8
Obtained 16 stack frames.
#0  0x0055bcc3620545 in burst_signal_handler(int, siginfo_t*, void*)
#1  0x007f5f6ae55a70 in __sigaction
#2  0x0055bcc1647a00 in AssetImporter::GetAssetPathName() const
#3  0x0055bcc2ab82be in AssetImporter_Get_Custom_PropAssetPath(ScriptingBackendNativeObjectPtrOpaque*)
#4  0x000000422bec8a in (wrapper managed-to-native) UnityEditor.AssetImporter:get_assetPath (UnityEditor.AssetImporter)
#5  0x000000422bead7 in (wrapper runtime-invoke) <Module>:runtime_invoke_bool__this__ (object,intptr,intptr,intptr)
#6  0x007f5e4665b7d7 in mono_print_method_from_ip
#7  0x007f5e467cb3a0 in mono_perfcounter_foreach
#8  0x007f5e467cc24d in mono_runtime_invoke
#9  0x0055bcc3d61413 in scripting_method_invoke(ScriptingMethodPtr, ScriptingObjectPtr, ScriptingArguments&, ScriptingExceptionPtr*, bool)
#10 0x0055bcc3d5b626 in ScriptingInvocation::Invoke(ScriptingExceptionPtr*, bool)
#11 0x0055bcc3d5b2fc in bool ScriptingInvocation::Invoke<bool>(ScriptingExceptionPtr*, bool)
#12 0x0055bcc097f7f9 in Scripting::UnityEditor::PluginImporterProxy::InvokeShouldOverridePredicate(ScriptingExceptionPtr*)
#13 0x0055bcc1e1e42c in IsAssemblyCompatible(TargetAssemblyInfo const&, core::basic_string<char, core::StringStorageDefault<char> >&, BuildTargetPlatformGroup, BuildTargetPlatform, bool, bool, std::map<core::basic_string<char, core::StringStorageDefault<char> >, core::basic_string<char, core::StringStorageDefault<char> >, std::less<core::basic_string<char, core::StringStorageDefault<char> > >, std::allocator<std::pair<core::basic_string<char, core::StringStorageDefault<char> > const, core::basic_string<char, core::StringStorageDefault<char> > > > >&)
#14 0x0055bcc1e253a6 in GetPrecompiledAssembliesManaged(bool, BuildTargetPlatformGroup, BuildTargetPlatform)
#15 0x00000041639d7b in (wrapper managed-to-native) UnityEditor.Scripting.ScriptCompilation.PrecompiledAssemblyProvider:GetPrecompiledAssembliesInternal (bool,UnityEditor.BuildTargetGroup,UnityEditor.BuildTarget)
Launching bug reporter
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".

Available platform plugins are: xcb.

Reinstalling the application may fix this problem.
```
