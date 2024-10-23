From: "sofiedotcafe" <sofie.halenius@sofie.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stardrop: init at 1.2.1
Date: Wed, 23 Oct 2024 13:36:20 +0000
Message-ID: <350713.patch.a0310cbae382@nixpkgs.nixlore.dev>
In-Reply-To: <350713@nixpkgs.nixlore.dev>
References: <350713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350713/commits/a0310cbae382d423ba074749f911c19f086d69b7
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardrop/csproj-build.patch |  92 +++
 pkgs/by-name/st/stardrop/deps.json          | 257 ++++++
 pkgs/by-name/st/stardrop/dotnet-8.patch     | 830 ++++++++++++++++++++
 pkgs/by-name/st/stardrop/package.nix        |  98 +++
 pkgs/by-name/st/stardrop/stardrop.ico       | Bin 0 -> 6533 bytes
 5 files changed, 1277 insertions(+)
 create mode 100644 pkgs/by-name/st/stardrop/csproj-build.patch
 create mode 100644 pkgs/by-name/st/stardrop/deps.json
 create mode 100644 pkgs/by-name/st/stardrop/dotnet-8.patch
 create mode 100644 pkgs/by-name/st/stardrop/package.nix
 create mode 100644 pkgs/by-name/st/stardrop/stardrop.ico

diff --git a/pkgs/by-name/st/stardrop/csproj-build.patch b/pkgs/by-name/st/stardrop/csproj-build.patch
new file mode 100644
index 000000000000..7f003e112660
--- /dev/null
+++ b/pkgs/by-name/st/stardrop/csproj-build.patch
@@ -0,0 +1,92 @@
+diff --git a/Stardrop/Stardrop.csproj b/Stardrop/Stardrop.csproj
+index 3eb4c3a..7342618 100644
+--- a/Stardrop/Stardrop.csproj
++++ b/Stardrop/Stardrop.csproj
+@@ -82,87 +82,4 @@
+ 			<Generator>MSBuild:Compile</Generator>
+ 		</Content>
+ 	</ItemGroup>
+-
+-	<ItemGroup Condition="$(Configuration)=='Release' And $(RuntimeIdentifier)=='linux-x64'">
+-		<WSL Include="wsl" Condition="$([MSBuild]::IsOSPlatform('Windows'))" />
+-		<BashScript Include="$(ProjectDir)\Assets\Stardrop.sh" />
+-		<RenameExecutableLinux Include="$(PublishDir)\Stardrop" />
+-		<RenameDatabaseLinux Include="$(PublishDir)\Stardrop.pdb" />
+-		<ZipName Include="Stardrop-linux-x64.zip" />
+-	</ItemGroup>
+-
+-	<Target Name="FolderProfile - Linux" AfterTargets="Publish" Condition="$(Configuration)=='Release' And $(RuntimeIdentifier)=='linux-x64'">
+-		<Delete Files="$(PublishDir)/$(ZipName)" />
+-
+-		<Copy SourceFiles="@(RenameExecutableLinux)" DestinationFiles="@(RenameExecutableLinux-&gt;Replace('Stardrop','Internal'))" />
+-		<Copy SourceFiles="@(RenameDatabaseLinux)" DestinationFiles="@(RenameDatabaseLinux-&gt;Replace('Stardrop','Internal'))" />
+-		<Delete Files="@(RenameExecutableLinux);@(RenameDatabaseLinux)" />
+-
+-		<Copy SourceFiles="@(BashScript)" DestinationFolder="$(PublishDir)" />
+-
+-		<Exec Command="@(WSL) mkdir Stardrop" WorkingDirectory="$(PublishDir)" />
+-
+-		<Move SourceFiles="$(PublishDir)/Internal;$(PublishDir)/Internal.pdb;$(PublishDir)/Stardrop.sh" DestinationFolder="$(PublishDir)/Stardrop" />
+-		<Exec Command="@(WSL) mv Themes Stardrop" WorkingDirectory="$(PublishDir)" />
+-		<Exec Command="@(WSL) mv i18n Stardrop" WorkingDirectory="$(PublishDir)" />
+-
+-		<Exec Command="@(WSL) chmod 755 Stardrop" WorkingDirectory="$(PublishDir)" />
+-		<Exec Command="@(WSL) chmod +x Stardrop.sh" WorkingDirectory="$(PublishDir)/Stardrop" />
+-		<Exec Command="@(WSL) chmod 644 Internal" WorkingDirectory="$(PublishDir)/Stardrop" />
+-		<Exec Command="@(WSL) chmod 644 Internal.pdb" WorkingDirectory="$(PublishDir)/Stardrop" />
+-		<Exec Command="@(WSL) zip -r @(ZipName) Stardrop" WorkingDirectory="$(PublishDir)" />
+-
+-		<RemoveDir Directories="$(PublishDir)/Stardrop" />
+-	</Target>
+-
+-	<ItemGroup Condition="$(Configuration)=='Release' And $(RuntimeIdentifier)=='osx-x64'">
+-		<WSL Include="wsl" />
+-		<TempFolderPath Include="Stardrop_Temp" />
+-		<AppFolderPath Include="$(ProjectDir)Assets\Stardrop.app" />
+-		<MacOSFolderPath Include="Stardrop.app\Contents\MacOS" />
+-		<InfoPath Include="$(ProjectDir)\Assets\Info.plist" />
+-		<IconPath Include="$(ProjectDir)\Assets\Stardrop.icns" />
+-		<ZipName Include="Stardrop-osx-x64.zip" />
+-	</ItemGroup>
+-
+-	<Target Name="FolderProfile - MacOS" AfterTargets="Publish" Condition="$(Configuration)=='Release' And $(RuntimeIdentifier)=='osx-x64'">
+-		<Exec Command="del @(ZipName) 2&gt;nul" WorkingDirectory="$(PublishDir)" />
+-
+-		<Exec Command="xcopy /E /I /Y &quot;@(AppFolderPath)&quot; Stardrop.app" WorkingDirectory="$(PublishDir)" />
+-
+-		<Exec Command="move Themes @(MacOSFolderPath)" WorkingDirectory="$(PublishDir)" />
+-		<Exec Command="move i18n @(MacOSFolderPath)" WorkingDirectory="$(PublishDir)" />
+-		<Exec Command="move *.dylib @(MacOSFolderPath)" WorkingDirectory="$(PublishDir)" />
+-		<Exec Command="move Stardrop @(MacOSFolderPath)" WorkingDirectory="$(PublishDir)" />
+-		<Exec Command="move Stardrop.pdb @(MacOSFolderPath)" WorkingDirectory="$(PublishDir)" />
+-
+-		<Copy SourceFiles="@(InfoPath)" DestinationFolder="$(PublishDir)/Stardrop.app/Contents" />
+-		<Copy SourceFiles="@(IconPath)" DestinationFolder="$(PublishDir)/Stardrop.app/Contents/Resources" />
+-
+-		<Exec Command="@(WSL) chmod +x Stardrop" WorkingDirectory="$(PublishDir)@(MacOSFolderPath)" />
+-
+-		<Exec Command="@(WSL) zip -r @(ZipName) Stardrop.app" WorkingDirectory="$(PublishDir)" />
+-		<Exec Command="rmdir Stardrop.app /S /Q" WorkingDirectory="$(PublishDir)" />
+-	</Target>
+-
+-
+-	<ItemGroup Condition="$(Configuration)=='Release' And $(RuntimeIdentifier)=='win-x64'">
+-		<WSL Include="wsl" />
+-		<TempFolderPath Include="Stardrop_Temp" />
+-		<ZipName Include="Stardrop-win-x64.zip" />
+-	</ItemGroup>
+-
+-	<Target Name="FolderProfile - Windows" AfterTargets="Publish" Condition="$(Configuration)=='Release' And $(RuntimeIdentifier)=='win-x64'">
+-		<Exec Command="del @(ZipName) 2&gt;nul" WorkingDirectory="$(PublishDir)" />
+-
+-		<Exec Command="@(WSL) mkdir @(TempFolderPath)" WorkingDirectory="$(PublishDir)" />
+-
+-		<Exec Command="@(WSL) mv Themes @(TempFolderPath)" WorkingDirectory="$(PublishDir)" />
+-		<Exec Command="@(WSL) mv i18n @(TempFolderPath)" WorkingDirectory="$(PublishDir)" />
+-		<Exec Command="@(WSL) mv Stardrop.exe Stardrop.pdb @(TempFolderPath)" WorkingDirectory="$(PublishDir)" />
+-
+-		<Exec Command="ren @(TempFolderPath) Stardrop" WorkingDirectory="$(PublishDir)" />
+-		<Exec Command="@(WSL) zip -r @(ZipName) Stardrop" WorkingDirectory="$(PublishDir)" />
+-		<Exec Command="rmdir Stardrop /S /Q" WorkingDirectory="$(PublishDir)" />
+-	</Target>
+ </Project>
diff --git a/pkgs/by-name/st/stardrop/deps.json b/pkgs/by-name/st/stardrop/deps.json
new file mode 100644
index 000000000000..662bb4d2ef27
--- /dev/null
+++ b/pkgs/by-name/st/stardrop/deps.json
@@ -0,0 +1,257 @@
+[
+  {
+    "pname": "Avalonia",
+    "version": "11.2.8",
+    "hash": "sha256-GbZIXopQh6VSRLAg47TRWHvMYEl5/c7rtvNmFnlDhAo="
+  },
+  {
+    "pname": "Avalonia.Angle.Windows.Natives",
+    "version": "2.1.22045.20230930",
+    "hash": "sha256-RxPcWUT3b/+R3Tu5E5ftpr5ppCLZrhm+OTsi0SwW3pc="
+  },
+  {
+    "pname": "Avalonia.BuildServices",
+    "version": "0.0.31",
+    "hash": "sha256-wgtodGf644CsUZEBIpFKcUjYHTbnu7mZmlr8uHIxeKA="
+  },
+  {
+    "pname": "Avalonia.Controls.ColorPicker",
+    "version": "11.2.8",
+    "hash": "sha256-jcCErs44R9tl6zjMkRxdwU9lBxv13MOZMi9Hcm7Tals="
+  },
+  {
+    "pname": "Avalonia.Controls.DataGrid",
+    "version": "11.2.8",
+    "hash": "sha256-bAbHI5bKyTYksXsnOS5poBBxdhYQE/HSj52YxqGvkok="
+  },
+  {
+    "pname": "Avalonia.Controls.ItemsRepeater",
+    "version": "11.1.5",
+    "hash": "sha256-k4ZYqXFtyLet3wJB4ZJvaPYbcl0K0oKK04yoesbmCXQ="
+  },
+  {
+    "pname": "Avalonia.Desktop",
+    "version": "11.2.8",
+    "hash": "sha256-Mr2x3hm3ArlQwGlWO9MuFWUelf4EVmVPAGANm1MxM1o="
+  },
+  {
+    "pname": "Avalonia.Diagnostics",
+    "version": "11.2.8",
+    "hash": "sha256-3+88G0O1LrQSCSxI6s0aFD34nhgqTH1b3rMXBaXqY0M="
+  },
+  {
+    "pname": "Avalonia.FreeDesktop",
+    "version": "11.2.8",
+    "hash": "sha256-X9VxRmeK6Vu8c9ILtF/KyDi0B0CmjeZcTRnwouCYOWg="
+  },
+  {
+    "pname": "Avalonia.Markup.Xaml.Loader",
+    "version": "11.2.8",
+    "hash": "sha256-m0HPa62SFaWNvOKkVvlTcTwnDxY6gvs25jdcdnTJlhg="
+  },
+  {
+    "pname": "Avalonia.Native",
+    "version": "11.2.8",
+    "hash": "sha256-YVjhd2fjOamYdYEh4jGGZy06xPAq3juTH2nC7cOlGOA="
+  },
+  {
+    "pname": "Avalonia.ReactiveUI",
+    "version": "11.2.8",
+    "hash": "sha256-ReMIcC/paWEVWVI8saKhy9j/W4NN89+MNY80GHztUAQ="
+  },
+  {
+    "pname": "Avalonia.Remote.Protocol",
+    "version": "11.2.8",
+    "hash": "sha256-v30kDbStvHAS4IOV0wEkWYXOdh4SdjaDEcKVD+6xpzc="
+  },
+  {
+    "pname": "Avalonia.Skia",
+    "version": "11.2.8",
+    "hash": "sha256-V84jNsrMNguAt9ZdSEf74F4OTC3WyXLuLrkByxfHJe4="
+  },
+  {
+    "pname": "Avalonia.Themes.Fluent",
+    "version": "11.2.8",
+    "hash": "sha256-qHwn8BPAPHxNJ3Ya3xPUhEzItXVjNbI5YjEsNqQLJ8s="
+  },
+  {
+    "pname": "Avalonia.Themes.Simple",
+    "version": "11.2.8",
+    "hash": "sha256-vEFjwS+X6EkxVXDFk97b4S4AjbLVjPD3dYVADrBnoXo="
+  },
+  {
+    "pname": "Avalonia.Win32",
+    "version": "11.2.8",
+    "hash": "sha256-3XYJXXT9IMECwCNbrzV49x0pyJZx6Vbib53Vbe9Gfjg="
+  },
+  {
+    "pname": "Avalonia.X11",
+    "version": "11.2.8",
+    "hash": "sha256-+m8pNxda2vyFVBR+7IhkTaQ4Zm7gqkT0XgKSp+lWWmA="
+  },
+  {
+    "pname": "CommandLineParser",
+    "version": "2.9.1",
+    "hash": "sha256-ApU9y1yX60daSjPk3KYDBeJ7XZByKW8hse9NRZGcjeo="
+  },
+  {
+    "pname": "DynamicData",
+    "version": "8.4.1",
+    "hash": "sha256-r+haH5VlmZFJTEJ3UedsYybw+oddn/CSvfm6x7PrrQ4="
+  },
+  {
+    "pname": "HarfBuzzSharp",
+    "version": "7.3.0.3",
+    "hash": "sha256-1vDIcG1aVwVABOfzV09eAAbZLFJqibip9LaIx5k+JxM="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Linux",
+    "version": "7.3.0.3",
+    "hash": "sha256-HW5r16wdlgDMbE/IfE5AQGDVFJ6TS6oipldfMztx+LM="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.macOS",
+    "version": "7.3.0.3",
+    "hash": "sha256-UpAVfRIYY8Wh8xD4wFjrXHiJcvlBLuc2Xdm15RwQ76w="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.WebAssembly",
+    "version": "7.3.0.3",
+    "hash": "sha256-jHrU70rOADAcsVfVfozU33t/5B5Tk0CurRTf4fVQe3I="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Win32",
+    "version": "7.3.0.3",
+    "hash": "sha256-v/PeEfleJcx9tsEQAo5+7Q0XPNgBqiSLNnB2nnAGp+I="
+  },
+  {
+    "pname": "Json.More.Net",
+    "version": "2.1.2",
+    "hash": "sha256-Uq9WkMSMErpUjdOgoM88MnH5KhZPzvoeGUBkfkTbHjI="
+  },
+  {
+    "pname": "MicroCom.Runtime",
+    "version": "0.11.0",
+    "hash": "sha256-VdwpP5fsclvNqJuppaOvwEwv2ofnAI5ZSz2V+UEdLF0="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection",
+    "version": "9.0.4",
+    "hash": "sha256-ck7PqIL/3vodYky+d7YX218n+detOoEjZeMr1EqTFPg="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
+    "version": "9.0.4",
+    "hash": "sha256-6WcGpsAYRhrpHloEom0oVP7Ff4Gh/O1XWJETJJ3LvEQ="
+  },
+  {
+    "pname": "Microsoft.Extensions.Primitives",
+    "version": "5.0.1",
+    "hash": "sha256-e4uoLnUSmON4If9qJh78+4z14IzW9qCu5YkqLdQqWQU="
+  },
+  {
+    "pname": "Microsoft.NETCore.Platforms",
+    "version": "5.0.0",
+    "hash": "sha256-LIcg1StDcQLPOABp4JRXIs837d7z0ia6+++3SF3jl1c="
+  },
+  {
+    "pname": "Microsoft.Win32.Registry",
+    "version": "5.0.0",
+    "hash": "sha256-9kylPGfKZc58yFqNKa77stomcoNnMeERXozWJzDcUIA="
+  },
+  {
+    "pname": "Projektanker.Icons.Avalonia",
+    "version": "9.6.1",
+    "hash": "sha256-vO6CqlO3EjzGYElIjy6r2d5b8g33P1m4EoqYuew9anM="
+  },
+  {
+    "pname": "Projektanker.Icons.Avalonia.MaterialDesign",
+    "version": "9.6.1",
+    "hash": "sha256-5e/MUcfACOKbX6Wgc+L/3nuDDbS8ccTXwZ0G5obo7Kw="
+  },
+  {
+    "pname": "ReactiveUI",
+    "version": "20.1.1",
+    "hash": "sha256-p9l2GMzBRchKb4gW9pQ3DIKhs2O9fX3t/V7jDDztBqE="
+  },
+  {
+    "pname": "Semver",
+    "version": "3.0.0",
+    "hash": "sha256-nX5ka27GY6pz9S73H6sLSQCrnAyyI9xDVdzrtlMp4BQ="
+  },
+  {
+    "pname": "SharpCompress",
+    "version": "0.39.0",
+    "hash": "sha256-Me88MMn5NUiw5bugFKCKFRnFSXQKIFZJ+k97Ex6jgZE="
+  },
+  {
+    "pname": "SkiaSharp",
+    "version": "2.88.9",
+    "hash": "sha256-jZ/4nVXYJtrz9SBf6sYc/s0FxS7ReIYM4kMkrhZS+24="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Linux",
+    "version": "2.88.9",
+    "hash": "sha256-mQ/oBaqRR71WfS66mJCvcc3uKW7CNEHoPN2JilDbw/A="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.macOS",
+    "version": "2.88.9",
+    "hash": "sha256-qvGuAmjXGjGKMzOPBvP9VWRVOICSGb7aNVejU0lLe/g="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.WebAssembly",
+    "version": "2.88.9",
+    "hash": "sha256-vgFL4Pdy3O1RKBp+T9N3W4nkH9yurZ0suo8u3gPmmhY="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Win32",
+    "version": "2.88.9",
+    "hash": "sha256-kP5XM5GgwHGfNJfe4T2yO5NIZtiF71Ddp0pd1vG5V/4="
+  },
+  {
+    "pname": "Splat",
+    "version": "15.1.1",
+    "hash": "sha256-WipAVaUx2HrYNQ9LcYm496LndmSpVbuzJxzP9FA6Ohg="
+  },
+  {
+    "pname": "System.Buffers",
+    "version": "4.6.0",
+    "hash": "sha256-c2QlgFB16IlfBms5YLsTCFQ/QeKoS6ph1a9mdRkq/Jc="
+  },
+  {
+    "pname": "System.ComponentModel.Annotations",
+    "version": "5.0.0",
+    "hash": "sha256-0pST1UHgpeE6xJrYf5R+U7AwIlH3rVC3SpguilI/MAg="
+  },
+  {
+    "pname": "System.IO.Pipelines",
+    "version": "8.0.0",
+    "hash": "sha256-LdpB1s4vQzsOODaxiKstLks57X9DTD5D6cPx8DE1wwE="
+  },
+  {
+    "pname": "System.Reactive",
+    "version": "6.0.1",
+    "hash": "sha256-Lo5UMqp8DsbVSUxa2UpClR1GoYzqQQcSxkfyFqB/d4Q="
+  },
+  {
+    "pname": "System.Security.AccessControl",
+    "version": "5.0.0",
+    "hash": "sha256-ueSG+Yn82evxyGBnE49N4D+ngODDXgornlBtQ3Omw54="
+  },
+  {
+    "pname": "System.Security.Principal.Windows",
+    "version": "5.0.0",
+    "hash": "sha256-CBOQwl9veFkrKK2oU8JFFEiKIh/p+aJO+q9Tc2Q/89Y="
+  },
+  {
+    "pname": "Tmds.DBus.Protocol",
+    "version": "0.20.0",
+    "hash": "sha256-CRW/tkgsuBiBJfRwou12ozRQsWhHDooeP88E5wWpWJw="
+  },
+  {
+    "pname": "ZstdSharp.Port",
+    "version": "0.8.4",
+    "hash": "sha256-4bFUNK++6yUOnY7bZQiibClSJUQjH0uIiUbQLBtPWbo="
+  }
+]
diff --git a/pkgs/by-name/st/stardrop/dotnet-8.patch b/pkgs/by-name/st/stardrop/dotnet-8.patch
new file mode 100644
index 000000000000..225a8c52c32e
--- /dev/null
+++ b/pkgs/by-name/st/stardrop/dotnet-8.patch
@@ -0,0 +1,830 @@
+diff --git a/Stardrop/App.axaml b/Stardrop/App.axaml
+index 5c386ac..d24dbb2 100644
+--- a/Stardrop/App.axaml
++++ b/Stardrop/App.axaml
+@@ -8,7 +8,6 @@
+ 	</Application.DataTemplates>
+ 
+ 	<Application.Styles>
+-		<FluentTheme Mode="Light" />
+-		<StyleInclude Source="avares://Avalonia.Controls.DataGrid/Themes/Fluent.xaml"/>
++		<FluentTheme />
+ 	</Application.Styles>
+ </Application>
+diff --git a/Stardrop/App.axaml.cs b/Stardrop/App.axaml.cs
+index d8b5614..0fbc1a2 100644
+--- a/Stardrop/App.axaml.cs
++++ b/Stardrop/App.axaml.cs
+@@ -2,14 +2,16 @@ using Avalonia;
+ using Avalonia.Controls.ApplicationLifetimes;
+ using Avalonia.Markup.Xaml;
+ using Avalonia.Styling;
++using Microsoft.Extensions.DependencyInjection;
+ using Stardrop.Models.Nexus.Web;
+ using Stardrop.Utilities;
+-using Stardrop.Utilities.External;
+ using Stardrop.Views;
+ using System;
+ using System.Collections.Generic;
+ using System.IO;
+ using System.Linq;
++using Projektanker.Icons.Avalonia;
++using Projektanker.Icons.Avalonia.MaterialDesign;
+ 
+ namespace Stardrop
+ {
+@@ -17,39 +19,67 @@ namespace Stardrop
+     {
+         public override void Initialize()
+         {
++            base.Initialize();  // Ensure Avalonia's internal initialization happens
++
+             AvaloniaXamlLoader.Load(this);
+ 
+-            // Verify that the helper is instantiated, if it isn't then this code is likely reached by Avalonia's previewer and bypassed Main
++            // Initialize helper if it's null
+             if (Program.helper is null)
+             {
+                 Program.helper = new Helper();
+             }
+ 
+-            // Load in translations
++            // Load translations
+             Program.translation.LoadTranslations();
+ 
+-            // Handle adding the themes
+-            Dictionary<string, IStyle> themes = new Dictionary<string, IStyle>();
+-            foreach (string fileFullName in Directory.EnumerateFiles(Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "Themes"), "*.xaml"))
++            // Load and apply themes
++            LoadThemes();
++
++            // Register MDI icons (or any other icons you may want to use)
++            IconProvider.Current.Register<MaterialDesignIconProvider>();
++    
++            // Set the selected theme, fallback to the first if the selected one is not available
++            Current.Styles.Insert(0, GetThemeForCurrentSettings());
++        }
++
++        private void LoadThemes()
++        {
++            var themeDirectory = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "Themes");
++            Dictionary<string, Styles> themes = new Dictionary<string, Styles>();
++
++            foreach (string fileFullName in Directory.EnumerateFiles(themeDirectory, "*.xaml"))
+             {
+                 try
+                 {
+                     var themeName = Path.GetFileNameWithoutExtension(fileFullName);
+                     themes[themeName] = AvaloniaRuntimeXamlLoader.Parse<Styles>(File.ReadAllText(fileFullName));
+-                    Program.helper.Log($"Loaded theme {Path.GetFileNameWithoutExtension(fileFullName)}", Helper.Status.Debug);
++                    Program.helper.Log($"Loaded theme {themeName}", Helper.Status.Debug);
+                 }
+                 catch (Exception ex)
+                 {
+-                    Program.helper.Log($"Unable to load theme on {Path.GetFileNameWithoutExtension(fileFullName)}: {ex}", Helper.Status.Warning);
++                    Program.helper.Log($"Unable to load theme from {fileFullName}: {ex}", Helper.Status.Warning);
+                 }
+             }
+ 
+-            Current.Styles.Insert(0, !themes.ContainsKey(Program.settings.Theme) ? themes.Values.First() : themes[Program.settings.Theme]);
++            Current.Styles.Insert(0, themes.GetValueOrDefault(Program.settings.Theme, themes.Values.First()));
++        }
++
++        private Styles GetThemeForCurrentSettings()
++        {
++            var themeDirectory = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "Themes");
++            var availableThemes = Directory.EnumerateFiles(themeDirectory, "*.xaml")
++                .ToDictionary(
++                    file => Path.GetFileNameWithoutExtension(file),
++                    file => AvaloniaRuntimeXamlLoader.Parse<Styles>(File.ReadAllText(file))
++                );
++
++            // Return the selected theme or the first available one
++            return availableThemes.GetValueOrDefault(Program.settings.Theme, availableThemes.Values.First());
+         }
+ 
+         private async void OnUrlsOpen(object? sender, UrlOpenedEventArgs e, MainWindow mainWindow)
+         {
+-            foreach (string? url in e.Urls.Where(u => String.IsNullOrEmpty(u) is false))
++            foreach (string? url in e.Urls.Where(u => !string.IsNullOrEmpty(u)))
+             {
+                 await mainWindow.ProcessNXMLink(new NXM() { Link = url, Timestamp = DateTime.Now });
+             }
+@@ -62,7 +92,7 @@ namespace Stardrop
+                 var mainWindow = new MainWindow();
+                 desktop.MainWindow = mainWindow;
+ 
+-                // Register events
++                // Register event handler for URLs
+                 this.UrlsOpened += (sender, e) => OnUrlsOpen(sender, e, mainWindow);
+             }
+ 
+diff --git a/Stardrop/Program.cs b/Stardrop/Program.cs
+index d1f6e1c..bbe9c20 100644
+--- a/Stardrop/Program.cs
++++ b/Stardrop/Program.cs
+@@ -1,6 +1,7 @@
+ using Avalonia;
+ using Avalonia.ReactiveUI;
+ using CommandLine;
++using Microsoft.Extensions.DependencyInjection;
+ using Projektanker.Icons.Avalonia;
+ using Projektanker.Icons.Avalonia.MaterialDesign;
+ using Semver;
+@@ -45,9 +46,6 @@ namespace Stardrop
+             public string? NXMLink { get; set; }
+         }
+ 
+-        // Initialization code. Don't use any Avalonia, third-party APIs or any
+-        // SynchronizationContext-reliant code before AppMain is called: things aren't initialized
+-        // yet and stuff might break.
+         [STAThread]
+         public static void Main(string[] args)
+         {
+@@ -146,6 +144,7 @@ namespace Stardrop
+                 }
+                 translation.LoadTranslations(translation.GetLanguage(settings.Language));
+ 
++                // Start Avalonia with the DI setup
+                 BuildAvaloniaApp().StartWithClassicDesktopLifetime(args);
+             }
+             catch (Exception ex)
+@@ -232,12 +231,23 @@ namespace Stardrop
+         // Avalonia configuration, don't remove; also used by visual designer.
+         public static AppBuilder BuildAvaloniaApp()
+         {
++            // Create a new service collection and configure it
++            var services = new ServiceCollection();
++            services.AddSingleton<MaterialDesignIconProvider>();
++
++            // Create the service provider
++            var serviceProvider = services.BuildServiceProvider();
++
+             return AppBuilder.Configure<App>()
+                 .UseReactiveUI()
+                 .UsePlatformDetect()
+-                .LogToTrace()
+-                .WithIcons(container => container
+-                .Register<MaterialDesignIconProvider>());
++                .AfterSetup(_ =>
++                {
++                    // At this point, you have access to the service provider
++                    // If you need to resolve services, you can do so here or in your views
++                    var iconProvider = serviceProvider.GetRequiredService<MaterialDesignIconProvider>();
++                    // You can inject the iconProvider into your app or window here as needed
++                });
+         }
+     }
+ }
+diff --git a/Stardrop/Stardrop.csproj b/Stardrop/Stardrop.csproj
+index 3eb4c3a..762ba46 100644
+--- a/Stardrop/Stardrop.csproj
++++ b/Stardrop/Stardrop.csproj
+@@ -1,7 +1,9 @@
+ ﻿<Project Sdk="Microsoft.NET.Sdk">
+ 	<PropertyGroup>
+ 		<OutputType>WinExe</OutputType>
+-		<TargetFramework>net7.0</TargetFramework>
++		<TargetFramework>net8.0</TargetFramework>
++		<WarningLevel>0</WarningLevel>
++    	<TreatWarningsAsErrors>false</TreatWarningsAsErrors>
+ 		<Nullable>enable</Nullable>
+ 		<Version>1.2.1</Version>
+ 		<AppendTargetFrameworkToOutputPath>false</AppendTargetFrameworkToOutputPath>
+@@ -30,20 +32,24 @@
+ 		<None Remove="Themes\Solarized-Lite.xaml" />
+ 	</ItemGroup>
+ 	<ItemGroup>
+-		<PackageReference Include="Avalonia" Version="0.10.17" />
+-		<PackageReference Include="Avalonia.Controls.DataGrid" Version="0.10.17" />
+-		<PackageReference Include="Avalonia.Desktop" Version="0.10.17" />
++		<PackageReference Include="Avalonia" Version="11.2.8" />
++		<PackageReference Include="Avalonia.Controls.DataGrid" Version="11.2.8" />
++		<PackageReference Include="Avalonia.Controls.ItemsRepeater" Version="11.1.5" />
++		<PackageReference Include="Avalonia.Desktop" Version="11.2.8" />
+ 		<!--Condition below is needed to remove Avalonia.Diagnostics package from build output in Release configuration.-->
+-		<PackageReference Condition="'$(Configuration)' == 'Debug'" Include="Avalonia.Diagnostics" Version="0.10.17" />
+-		<PackageReference Include="Avalonia.Markup.Xaml.Loader" Version="0.10.17" />
+-		<PackageReference Include="Avalonia.ReactiveUI" Version="0.10.17" />
++		<PackageReference Condition="'$(Configuration)' == 'Debug'" Include="Avalonia.Diagnostics" Version="11.2.8" />
++		<PackageReference Include="Avalonia.Markup.Xaml.Loader" Version="11.2.8" />
++		<PackageReference Include="Avalonia.ReactiveUI" Version="11.2.8" />
++		<PackageReference Include="Avalonia.Themes.Fluent" Version="11.2.8" />
++		<PackageReference Include="Avalonia.Themes.Simple" Version="11.2.8" />
+ 		<PackageReference Include="CommandLineParser" Version="2.9.1" />
+-		<PackageReference Include="Json.More.Net" Version="2.0.1" />
++		<PackageReference Include="Json.More.Net" Version="2.1.2" />
++		<PackageReference Include="Microsoft.Extensions.DependencyInjection" Version="9.0.4" />
+ 		<PackageReference Include="Microsoft.Win32.Registry" Version="5.0.0" />
+-		<PackageReference Include="Projektanker.Icons.Avalonia" Version="5.13.0" />
+-		<PackageReference Include="Projektanker.Icons.Avalonia.MaterialDesign" Version="5.13.0" />
+-		<PackageReference Include="semver" Version="2.3.0" />
+-		<PackageReference Include="SharpCompress" Version="0.32.1" />
++		<PackageReference Include="Projektanker.Icons.Avalonia" Version="9.6.1" />
++		<PackageReference Include="Projektanker.Icons.Avalonia.MaterialDesign" Version="9.6.1" />
++		<PackageReference Include="semver" Version="3.0.0" />
++		<PackageReference Include="SharpCompress" Version="0.39.0" />
+ 	</ItemGroup>
+ 	<ItemGroup>
+ 		<Compile Update="Views\FlexibleOptionWindow.axaml.cs">
+diff --git a/Stardrop/ViewLocator.cs b/Stardrop/ViewLocator.cs
+index 6a7d132..0e9b70a 100644
+--- a/Stardrop/ViewLocator.cs
++++ b/Stardrop/ViewLocator.cs
+@@ -7,14 +7,22 @@ namespace Stardrop
+ {
+     public class ViewLocator : IDataTemplate
+     {
+-        public IControl Build(object data)
++        public Control Build(object data)
+         {
+             var name = data.GetType().FullName!.Replace("ViewModel", "View");
+             var type = Type.GetType(name);
+ 
+             if (type != null)
+             {
+-                return (Control)Activator.CreateInstance(type)!;
++                var control = Activator.CreateInstance(type) as Control;
++                if (control != null)
++                {
++                    return control;
++                }
++                else
++                {
++                    return new TextBlock { Text = "Error: Type does not implement Control" };
++                }
+             }
+             else
+             {
+diff --git a/Stardrop/ViewModels/MainWindowViewModel.cs b/Stardrop/ViewModels/MainWindowViewModel.cs
+index f7bfa86..065437c 100644
+--- a/Stardrop/ViewModels/MainWindowViewModel.cs
++++ b/Stardrop/ViewModels/MainWindowViewModel.cs
+@@ -24,7 +24,7 @@ namespace Stardrop.ViewModels
+     public class MainWindowViewModel : ViewModelBase
+     {
+         private string ChromeHint { get; set; } = "NoChrome";
+-        private bool HasSystemDecorations { get; set; } = true;
++        private SystemDecorations SystemDecorations { get; set; } = SystemDecorations.Full;
+         private bool ShowTitle { get; set; } = true;
+         private bool ShowMainMenu { get; set; } = true;
+         private bool ShowWindowMenu { get; set; } = true;
+diff --git a/Stardrop/Views/DownloadPanel.axaml b/Stardrop/Views/DownloadPanel.axaml
+index edb9843..c67a2fe 100644
+--- a/Stardrop/Views/DownloadPanel.axaml
++++ b/Stardrop/Views/DownloadPanel.axaml
+@@ -54,7 +54,7 @@
+                        Text="{i18n:Translate ui.downloads_panel.no_downloads_label}"
+                        IsVisible="{Binding !Downloads.Count}"/>
+             <ItemsRepeater x:Name="DownloadItems" 
+-                           Items="{Binding Downloads}"
++                           ItemsSource="{Binding Downloads}"
+                            Margin="0 12 0 12"
+                            IsVisible="{Binding !!Downloads.Count}">
+                 <ItemsRepeater.Layout>
+diff --git a/Stardrop/Views/FlexibleOptionWindow.axaml b/Stardrop/Views/FlexibleOptionWindow.axaml
+index 06bbc08..7c346c7 100644
+--- a/Stardrop/Views/FlexibleOptionWindow.axaml
++++ b/Stardrop/Views/FlexibleOptionWindow.axaml
+@@ -12,7 +12,7 @@
+         Width="300"
+         Height="150"
+         Background="{DynamicResource ThemeBackgroundBrush}"
+-        HasSystemDecorations="false"
++        SystemDecorations="None"
+         Icon="/Assets/icon.ico">
+ 
+ 	<Window.Styles>
+diff --git a/Stardrop/Views/FlexibleOptionWindow.axaml.cs b/Stardrop/Views/FlexibleOptionWindow.axaml.cs
+index 4a3c747..a4022b0 100644
+--- a/Stardrop/Views/FlexibleOptionWindow.axaml.cs
++++ b/Stardrop/Views/FlexibleOptionWindow.axaml.cs
+@@ -13,15 +13,15 @@ namespace Stardrop.Views
+ 
+         public FlexibleOptionWindow()
+         {
+-            InitializeComponent();
+-
++            #if DEBUG
++                        InitializeComponent(attachDevTools: true);
++            #else
++                        InitializeComponent();
++            #endif
++            
+             // Set the main window view
+             _viewModel = new FlexibleOptionWindowViewModel();
+             DataContext = _viewModel;
+-
+-#if DEBUG
+-            this.AttachDevTools();
+-#endif
+         }
+ 
+         public FlexibleOptionWindow(string messageText, string? firstButtonText = null, string? secondButtonText = null, string? thirdButtonText = null) : this()
+@@ -70,9 +70,6 @@ namespace Stardrop.Views
+             }
+         }
+ 
+-        private void InitializeComponent()
+-        {
+-            AvaloniaXamlLoader.Load(this);
+-        }
++
+     }
+ }
+diff --git a/Stardrop/Views/MainWindow.axaml b/Stardrop/Views/MainWindow.axaml
+index 179ee4e..ddd564e 100644
+--- a/Stardrop/Views/MainWindow.axaml
++++ b/Stardrop/Views/MainWindow.axaml
+@@ -16,13 +16,12 @@
+         Width="1430"
+         Height="800"
+         Background="{DynamicResource ThemeBackgroundBrush}"
+-        HasSystemDecorations="{Binding HasSystemDecorations}"
++        SystemDecorations="{Binding SystemDecorations}"
+         ExtendClientAreaToDecorationsHint="true"
+         ExtendClientAreaChromeHints="{Binding ChromeHint}"
+         ExtendClientAreaTitleBarHeightHint="-1"
+         CanResize="True"
+         Opened="MainWindow_Opened"
+-        Closing="MainWindow_Closing"
+         WindowStartupLocation="CenterScreen"
+         Icon="/Assets/icon.ico">
+ 
+@@ -95,9 +94,7 @@
+ 										CornerRadius="{DynamicResource OverlayCornerRadius}">
+ 									<ScrollViewer Classes="menuscroller">
+ 										<ItemsPresenter Name="PART_ItemsPresenter"
+-														Items="{TemplateBinding Items}"
+ 														ItemsPanel="{TemplateBinding ItemsPanel}"
+-														ItemTemplate="{TemplateBinding ItemTemplate}"
+ 														Margin="{DynamicResource MenuFlyoutScrollerMargin}"
+ 														Grid.IsSharedSizeScope="True" />
+ 									</ScrollViewer>
+@@ -218,11 +215,14 @@
+ 										BorderThickness="1">
+ 									<ScrollViewer HorizontalScrollBarVisibility="{TemplateBinding ScrollViewer.HorizontalScrollBarVisibility}"
+ 												  VerticalScrollBarVisibility="{TemplateBinding ScrollViewer.VerticalScrollBarVisibility}">
+-										<ItemsPresenter Name="PART_ItemsPresenter"
+-														Items="{TemplateBinding Items}"
+-														ItemsPanel="{TemplateBinding ItemsPanel}"
+-														ItemTemplate="{TemplateBinding ItemTemplate}"
+-														VirtualizationMode="{TemplateBinding VirtualizationMode}" />
++													<ItemsPresenter Name="PART_ItemsPresenter"
++																	ItemsPanel="{TemplateBinding ItemsPanel}">
++														<ItemsPresenter.ItemsPanel>
++															<ItemsPanelTemplate>
++																<VirtualizingStackPanel />
++															</ItemsPanelTemplate>
++														</ItemsPresenter.ItemsPanel>
++													</ItemsPresenter>
+ 									</ScrollViewer>
+ 								</Border>
+ 							</Popup>
+@@ -411,8 +411,6 @@
+ 			<Button Name="maximizeButton" i:Attached.Icon="mdi-window-maximize" Margin="0 0 -10 0" Foreground="{DynamicResource ThemeForegroundBrush}" Background="Transparent"/>
+ 			<Button Name="exitButton" i:Attached.Icon="mdi-close" Margin="0 0 -10 0" Foreground="{DynamicResource ThemeForegroundBrush}" Background="Transparent"/>
+ 		</Menu>
+-		<!-- ToolBar -->
+-		<Separator />
+ 
+ 		<DockPanel Name="profileBar" Grid.Row="2" Grid.Column="0">
+ 			<TextBlock Text="{i18n:Translate ui.main_window.labels.profile}" Foreground="{DynamicResource ThemeForegroundBrush}" Padding="7" Focusable="False" VerticalAlignment="Center" />
+@@ -457,7 +455,7 @@
+ 		</DockPanel>
+ 
+ 		<Border Name="dragOverBorder" Margin="10" DragDrop.AllowDrop="True" Grid.Row="3" Grid.ColumnSpan="2" BorderBrush="{DynamicResource HighlightBrush}" BorderThickness="2">
+-			<DataGrid Name="modGrid" Foreground="{DynamicResource DataGridRowForeground}" Background="{DynamicResource DataGridRowBackground}" AlternatingRowBackground="{DynamicResource AlternativeDataGridRowBackground}" CanUserSortColumns="True" CanUserResizeColumns="True" ScrollViewer.HorizontalScrollBarVisibility="Disabled">
++			<DataGrid Name="modGrid" Foreground="{DynamicResource DataGridRowForeground}" Background="{DynamicResource DataGridRowBackground}" CanUserSortColumns="True" CanUserResizeColumns="True" ScrollViewer.HorizontalScrollBarVisibility="Disabled">
+ 				<DataGrid.Resources>
+ 					<ContextMenu x:Key="GridColumnContextMenu" Name="gridColumnContextMenu" DataContext="{Binding $parent[DataGrid].DataContext}">
+ 						<MenuItem Header="{i18n:Translate ui.main_window.menu_items.context.columns.show_hide}" />
+@@ -499,6 +497,12 @@
+ 						<Setter Property="ContextMenu" Value="{StaticResource GridRowContextMenu}" />
+ 						<Setter Property="ToolTip.Tip" Value="{Binding Summary}" />
+ 					</Style>
++					<Style Selector="DataGridRow:nth-child(odd)">
++            			<Setter Property="Background" Value="{DynamicResource AlternativeDataGridRowBackground}"/>
++        			</Style>
++        			<Style Selector="DataGridRow:nth-child(even)">
++            			<Setter Property="Background" Value="{DynamicResource DataGridRowBackground}"/>
++        			</Style>
+ 				</DataGrid.Styles>
+ 				<DataGrid.Columns>
+ 					<DataGridTemplateColumn Header="{i18n:Translate ui.main_window.menu_headers.enabled}" Width="25" CanUserResize="False" CanUserSort="True" SortMemberPath="IsEnabled">
+@@ -554,7 +558,7 @@
+ 						</DataGridTemplateColumn.Header>
+ 						<DataGridTemplateColumn.CellTemplate>
+ 							<DataTemplate>
+-								<ListBox Items="{Binding HardRequirements}" Background="Transparent">
++								<ListBox ItemsSource="{Binding HardRequirements}" Background="Transparent">
+ 									<ListBox.ItemTemplate>
+ 										<DataTemplate>
+ 											<TextBlock Text="{Binding Path=Name}" Foreground="{DynamicResource DataGridRowForeground}" />
+@@ -570,7 +574,7 @@
+ 						</DataGridTemplateColumn.Header>
+ 						<DataGridTemplateColumn.CellTemplate>
+ 							<DataTemplate>
+-								<ListBox Items="{Binding MissingRequirements}" Background="Transparent">
++								<ListBox ItemsSource="{Binding MissingRequirements}" Background="Transparent">
+ 									<ListBox.ItemTemplate>
+ 										<DataTemplate>
+ 											<Button Content="{Binding Path=Name}" Classes="hyperlink" Command="{Binding $parent[DataGrid].DataContext.OpenBrowser}" CommandParameter="{Binding GenericLink}" Foreground="{DynamicResource HighlightForegroundBrush}"/>
+diff --git a/Stardrop/Views/MainWindow.axaml.cs b/Stardrop/Views/MainWindow.axaml.cs
+index 5faebc0..9b3b1e6 100644
+--- a/Stardrop/Views/MainWindow.axaml.cs
++++ b/Stardrop/Views/MainWindow.axaml.cs
+@@ -52,7 +52,11 @@ namespace Stardrop.Views
+ 
+         public MainWindow()
+         {
+-            InitializeComponent();
++            #if DEBUG
++                        InitializeComponent(attachDevTools: true);
++            #else
++                        InitializeComponent();
++            #endif
+ 
+             // Set the main window view
+             _viewModel = new MainWindowViewModel(Pathing.defaultModPath, Program.ApplicationVersion);
+@@ -63,7 +67,7 @@ namespace Stardrop.Views
+             var modGrid = this.FindControl<DataGrid>("modGrid");
+             modGrid.IsReadOnly = true;
+             modGrid.LoadingRow += (sender, e) => { e.Row.Header = e.Row.GetIndex() + 1; };
+-            modGrid.Items = _viewModel.DataView;
++            modGrid.ItemsSource = _viewModel.DataView;
+             AddHandler(DragDrop.DropEvent, Drop);
+             AddHandler(DragDrop.DragOverEvent, (sender, e) =>
+             {
+@@ -118,7 +122,7 @@ namespace Stardrop.Views
+             // Set profile list
+             _editorView = new ProfileEditorViewModel(Pathing.GetProfilesFolderPath());
+             var profileComboBox = this.FindControl<ComboBox>("profileComboBox");
+-            profileComboBox.Items = _editorView.Profiles;
++            profileComboBox.ItemsSource = _editorView.Profiles;
+             profileComboBox.SelectedIndex = 0;
+             if (_editorView.Profiles.FirstOrDefault(p => p.Name == Program.settings.LastSelectedProfileName) is Profile oldProfile && oldProfile is not null)
+             {
+@@ -172,6 +176,9 @@ namespace Stardrop.Views
+             // Handle filtering via textbox
+             this.FindControl<TextBox>("searchBox").AddHandler(KeyUpEvent, SearchBox_KeyUp);
+ 
++            // Subscribe to the Closing event
++            this.Closing += MainWindow_Closing;
++
+             // Handle filtering by searchFilterColumnBox
+             var searchFilterColumnBox = this.FindControl<ListBox>("searchFilterColumnBox");
+             searchFilterColumnBox.SelectionChanged += FilterListBox_SelectionChanged;
+@@ -195,10 +202,6 @@ namespace Stardrop.Views
+             }
+ 
+             Program.helper.Log($"Initialization complete!");
+-
+-#if DEBUG
+-            this.AttachDevTools();
+-#endif
+         }
+ 
+         private void MainWindow_KeyDown(object? sender, KeyEventArgs e)
+@@ -521,7 +524,7 @@ namespace Stardrop.Views
+             {
+                 originallySelectedModPaths.Add(selectedMod.Path);
+             }
+-            foreach (Mod mod in modGrid.Items)
++            foreach (Mod mod in modGrid.ItemsSource)
+             {
+                 if (originallySelectedModPaths.Contains(mod.Path))
+                 {
+@@ -2642,9 +2645,6 @@ namespace Stardrop.Views
+             });
+         }
+ 
+-        private void InitializeComponent()
+-        {
+-            AvaloniaXamlLoader.Load(this);
+-        }
++
+     }
+ }
+diff --git a/Stardrop/Views/MessageWindow.axaml b/Stardrop/Views/MessageWindow.axaml
+index 36f07ee..d3327a7 100644
+--- a/Stardrop/Views/MessageWindow.axaml
++++ b/Stardrop/Views/MessageWindow.axaml
+@@ -12,7 +12,7 @@
+         Width="300"
+         Height="150"
+         Background="{DynamicResource ThemeBackgroundBrush}"
+-        HasSystemDecorations="false"
++        SystemDecorations="None"
+         Icon="/Assets/icon.ico">
+ 
+ 	<Window.Styles>
+diff --git a/Stardrop/Views/MessageWindow.axaml.cs b/Stardrop/Views/MessageWindow.axaml.cs
+index 78560c6..ec67f36 100644
+--- a/Stardrop/Views/MessageWindow.axaml.cs
++++ b/Stardrop/Views/MessageWindow.axaml.cs
+@@ -12,15 +12,15 @@ namespace Stardrop.Views
+ 
+         public MessageWindow()
+         {
+-            InitializeComponent();
++            #if DEBUG
++                        InitializeComponent(attachDevTools: true);
++            #else
++                        InitializeComponent();
++            #endif
+ 
+             // Set the main window view
+             _viewModel = new MessageWindowViewModel();
+             DataContext = _viewModel;
+-
+-#if DEBUG
+-            this.AttachDevTools();
+-#endif
+         }
+ 
+         public MessageWindow(string messageText, string? positiveButtonText = null, string? negativeButtonText = null) : this()
+@@ -45,9 +45,6 @@ namespace Stardrop.Views
+             this.Close(false);
+         }
+ 
+-        private void InitializeComponent()
+-        {
+-            AvaloniaXamlLoader.Load(this);
+-        }
++
+     }
+ }
+diff --git a/Stardrop/Views/NexusInfo.axaml.cs b/Stardrop/Views/NexusInfo.axaml.cs
+index fbc497c..3e4b30f 100644
+--- a/Stardrop/Views/NexusInfo.axaml.cs
++++ b/Stardrop/Views/NexusInfo.axaml.cs
+@@ -14,10 +14,11 @@ namespace Stardrop.Views
+     {
+         public NexusInfo()
+         {
+-            InitializeComponent();
+-#if DEBUG
+-            this.AttachDevTools();
+-#endif
++            #if DEBUG
++                        InitializeComponent(attachDevTools: true);
++            #else
++                        InitializeComponent();
++            #endif
+         }
+ 
+ 
+@@ -39,9 +40,6 @@ namespace Stardrop.Views
+             this.Close(true);
+         }
+ 
+-        private void InitializeComponent()
+-        {
+-            AvaloniaXamlLoader.Load(this);
+-        }
++
+     }
+ }
+diff --git a/Stardrop/Views/NexusLogin.axaml.cs b/Stardrop/Views/NexusLogin.axaml.cs
+index 4044e1a..0f8c2a9 100644
+--- a/Stardrop/Views/NexusLogin.axaml.cs
++++ b/Stardrop/Views/NexusLogin.axaml.cs
+@@ -10,10 +10,11 @@ namespace Stardrop.Views
+     {
+         public NexusLogin()
+         {
+-            InitializeComponent();
+-#if DEBUG
+-            this.AttachDevTools();
+-#endif
++            #if DEBUG
++                        InitializeComponent(attachDevTools: true);
++            #else
++                        InitializeComponent();
++            #endif
+         }
+ 
+         public NexusLogin(MainWindowViewModel viewModel) : this()
+@@ -61,9 +62,6 @@ namespace Stardrop.Views
+             ApplyChanges();
+         }
+ 
+-        private void InitializeComponent()
+-        {
+-            AvaloniaXamlLoader.Load(this);
+-        }
++
+     }
+ }
+diff --git a/Stardrop/Views/ProfileEditor.axaml b/Stardrop/Views/ProfileEditor.axaml
+index 8e80f0a..c2913ae 100644
+--- a/Stardrop/Views/ProfileEditor.axaml
++++ b/Stardrop/Views/ProfileEditor.axaml
+@@ -13,7 +13,7 @@
+         Width="500"
+         Height="400"
+         Background="{DynamicResource ThemeBackgroundBrush}"
+-        HasSystemDecorations="true"
++        SystemDecorations="Full"
+         ExtendClientAreaToDecorationsHint="true"
+         ExtendClientAreaChromeHints="NoChrome"
+         ExtendClientAreaTitleBarHeightHint="-1"
+diff --git a/Stardrop/Views/ProfileEditor.axaml.cs b/Stardrop/Views/ProfileEditor.axaml.cs
+index 316286e..e3730c4 100644
+--- a/Stardrop/Views/ProfileEditor.axaml.cs
++++ b/Stardrop/Views/ProfileEditor.axaml.cs
+@@ -14,11 +14,11 @@ namespace Stardrop.Views
+ 
+         public ProfileEditor()
+         {
+-            InitializeComponent();
+-
+-#if DEBUG
+-            this.AttachDevTools();
+-#endif
++            #if DEBUG
++                        InitializeComponent(attachDevTools: true);
++            #else
++                        InitializeComponent();
++            #endif
+         }
+ 
+         public ProfileEditor(ProfileEditorViewModel viewModel) : this()
+@@ -27,7 +27,7 @@ namespace Stardrop.Views
+ 
+             // Load the profiles
+             var profileListBox = this.FindControl<ListBox>("profileList");
+-            profileListBox.Items = _viewModel.Profiles;
++            profileListBox.ItemsSource = _viewModel.Profiles;
+             profileListBox.SelectedIndex = 0;
+             profileListBox.SelectionChanged += ProfileListBox_SelectionChanged;
+ 
+diff --git a/Stardrop/Views/ProfileNaming.axaml.cs b/Stardrop/Views/ProfileNaming.axaml.cs
+index ca887a5..e3f708f 100644
+--- a/Stardrop/Views/ProfileNaming.axaml.cs
++++ b/Stardrop/Views/ProfileNaming.axaml.cs
+@@ -16,10 +16,11 @@ namespace Stardrop.Views
+ 
+         public ProfileNaming()
+         {
+-            InitializeComponent();
+-#if DEBUG
+-            this.AttachDevTools();
+-#endif
++            #if DEBUG
++                        InitializeComponent(attachDevTools: true);
++            #else
++                        InitializeComponent();
++            #endif
+         }
+ 
+         public ProfileNaming(ProfileEditorViewModel parentView, Profile? renameTarget = null) : this()
+@@ -89,9 +90,6 @@ namespace Stardrop.Views
+             }
+         }
+ 
+-        private void InitializeComponent()
+-        {
+-            AvaloniaXamlLoader.Load(this);
+-        }
++
+     }
+ }
+diff --git a/Stardrop/Views/SettingsWindow.axaml b/Stardrop/Views/SettingsWindow.axaml
+index 420ac1a..b07f8c6 100644
+--- a/Stardrop/Views/SettingsWindow.axaml
++++ b/Stardrop/Views/SettingsWindow.axaml
+@@ -12,7 +12,7 @@
+         MinHeight="430"
+         Width="430"
+         Background="{DynamicResource ThemeBackgroundBrush}"
+-        HasSystemDecorations="true"
++        SystemDecorations="Full"
+         ExtendClientAreaToDecorationsHint="true"
+         ExtendClientAreaChromeHints="NoChrome"
+         ExtendClientAreaTitleBarHeightHint="-1"
+@@ -113,11 +113,14 @@
+ 										BorderThickness="1">
+ 									<ScrollViewer HorizontalScrollBarVisibility="{TemplateBinding ScrollViewer.HorizontalScrollBarVisibility}"
+ 												  VerticalScrollBarVisibility="{TemplateBinding ScrollViewer.VerticalScrollBarVisibility}">
+-										<ItemsPresenter Name="PART_ItemsPresenter"
+-														Items="{TemplateBinding Items}"
+-														ItemsPanel="{TemplateBinding ItemsPanel}"
+-														ItemTemplate="{TemplateBinding ItemTemplate}"
+-														VirtualizationMode="{TemplateBinding VirtualizationMode}" />
++													<ItemsPresenter Name="PART_ItemsPresenter"
++																	ItemsPanel="{TemplateBinding ItemsPanel}">
++														<ItemsPresenter.ItemsPanel>
++															<ItemsPanelTemplate>
++																<VirtualizingStackPanel />
++															</ItemsPanelTemplate>
++														</ItemsPresenter.ItemsPanel>
++													</ItemsPresenter>
+ 									</ScrollViewer>
+ 								</Border>
+ 							</Popup>
+diff --git a/Stardrop/Views/SettingsWindow.axaml.cs b/Stardrop/Views/SettingsWindow.axaml.cs
+index d7ebed3..dbb65c6 100644
+--- a/Stardrop/Views/SettingsWindow.axaml.cs
++++ b/Stardrop/Views/SettingsWindow.axaml.cs
+@@ -62,7 +62,7 @@ namespace Stardrop.Views
+             }
+ 
+             var themeComboBox = this.FindControl<ComboBox>("themeComboBox");
+-            themeComboBox.Items = _themes.Keys;
++            themeComboBox.ItemsSource = _themes.Keys;
+             themeComboBox.SelectedItem = !_themes.ContainsKey(Program.settings.Theme) ? _themes.Keys.First() : Program.settings.Theme;
+             themeComboBox.SelectionChanged += (sender, e) =>
+             {
+@@ -82,7 +82,7 @@ namespace Stardrop.Views
+             }
+ 
+             var preferredComboBox = this.FindControl<ComboBox>("preferredServerBox");
+-            preferredComboBox.Items = descriptionToServerEnum.Keys;
++            preferredComboBox.ItemsSource = descriptionToServerEnum.Keys;
+             preferredComboBox.SelectedItem = EnumParser.GetDescription(Program.settings.PreferredNexusServer);
+             preferredComboBox.SelectionChanged += (sender, e) =>
+             {
+@@ -91,7 +91,7 @@ namespace Stardrop.Views
+ 
+             // Handle adding the languages
+             var languageComboBox = this.FindControl<ComboBox>("languageComboBox");
+-            languageComboBox.Items = Program.translation.GetAvailableTranslations();
++            languageComboBox.ItemsSource = Program.translation.GetAvailableTranslations();
+             languageComboBox.SelectedItem = String.IsNullOrEmpty(Program.settings.Language) ? Program.translation.GetAvailableTranslations().First() : Program.translation.GetLanguage(Program.settings.Language);
+             languageComboBox.SelectionChanged += (sender, e) =>
+             {
+@@ -111,7 +111,7 @@ namespace Stardrop.Views
+             }
+ 
+             var groupingComboBox = this.FindControl<ComboBox>("groupingComboBox");
+-            groupingComboBox.Items = descriptionToModGroupingEnum.Keys;
++            groupingComboBox.ItemsSource = descriptionToModGroupingEnum.Keys;
+             groupingComboBox.SelectedItem = EnumParser.GetDescription(Program.settings.ModGroupingMethod);
+             groupingComboBox.SelectionChanged += (sender, e) =>
+             {
+@@ -336,10 +336,5 @@ namespace Stardrop.Views
+             textBox.Text = text;
+             textBox.CaretIndex = text.Length - 1;
+         }
+-
+-        private void InitializeComponent()
+-        {
+-            AvaloniaXamlLoader.Load(this);
+-        }
+     }
+ }
+diff --git a/Stardrop/Views/WarningWindow.axaml b/Stardrop/Views/WarningWindow.axaml
+index c56f820..482bffa 100644
+--- a/Stardrop/Views/WarningWindow.axaml
++++ b/Stardrop/Views/WarningWindow.axaml
+@@ -12,7 +12,7 @@
+         Width="300"
+         Height="150"
+         Background="{DynamicResource ThemeBackgroundBrush}"
+-        HasSystemDecorations="false"
++        SystemDecorations="None"
+         Icon="/Assets/icon.ico">
+ 
+ 	<Window.Styles>
+diff --git a/Stardrop/Views/WarningWindow.axaml.cs b/Stardrop/Views/WarningWindow.axaml.cs
+index 9199a65..403c981 100644
+--- a/Stardrop/Views/WarningWindow.axaml.cs
++++ b/Stardrop/Views/WarningWindow.axaml.cs
+@@ -17,18 +17,18 @@ namespace Stardrop.Views
+ 
+         public WarningWindow()
+         {
+-            InitializeComponent();
+-
++            #if DEBUG
++                        InitializeComponent(attachDevTools: true);
++            #else
++                        InitializeComponent();
++            #endif
++            
+             // Set the datacontext
+             _viewModel = new WarningWindowViewModel();
+             DataContext = _viewModel;
+ 
+             this.WindowStartupLocation = WindowStartupLocation.CenterOwner;
+             this.SizeToContent = SizeToContent.Height;
+-
+-#if DEBUG
+-            this.AttachDevTools();
+-#endif
+         }
+ 
+         public WarningWindow(string warningText, string buttonText) : this()
+@@ -106,10 +106,5 @@ namespace Stardrop.Views
+         {
+             this.Close();
+         }
+-
+-        private void InitializeComponent()
+-        {
+-            AvaloniaXamlLoader.Load(this);
+-        }
+     }
+ }
diff --git a/pkgs/by-name/st/stardrop/package.nix b/pkgs/by-name/st/stardrop/package.nix
new file mode 100644
index 000000000000..453f61d21c9b
--- /dev/null
+++ b/pkgs/by-name/st/stardrop/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  imagemagick,
+  fetchFromGitHub,
+  buildFHSEnv,
+  appimageTools,
+  buildDotnetModule,
+  dotnetCorePackages,
+  writeShellScript,
+  makeDesktopItem,
+  copyDesktopItems,
+  extraThemes ? [ ],
+}:
+
+let
+  pname = "stardrop";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "Floogen";
+    repo = "stardrop";
+    rev = "v${version}";
+    hash = "sha256-VN0SrvBT5JUNraeh6YyRhcnoOl+mOB2/zk/rQeJidI8=";
+  };
+
+  unwrapped = buildDotnetModule {
+    inherit pname version src;
+
+    patches = [
+      ./csproj-build.patch
+      ./dotnet-8.patch
+    ];
+
+    projectFile = "Stardrop/Stardrop.csproj";
+    executables = [ "Stardrop" ];
+
+    dotnet-sdk = dotnetCorePackages.sdk_8_0;
+    dotnet-runtime = dotnetCorePackages.runtime_8_0;
+    nugetDeps = ./deps.json;
+
+    nativeBuildInputs = [
+      copyDesktopItems
+      imagemagick
+    ];
+
+    postInstall = builtins.concatStringsSep "\n" (
+      map (theme: "cp ${theme} $out/lib/stardrop/Themes/${builtins.baseNameOf theme}") extraThemes
+    );
+
+    postFixup = ''
+      for size in 16 32 64 256; do
+        mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
+          magick ${./stardrop.ico} -background none -resize "$size"x"$size" -flatten \
+            $out/share/icons/hicolor/"$size"x"$size"/apps/stardrop.png
+      done;
+    '';
+
+    desktopItems = [
+      (makeDesktopItem {
+        name = "stardrop";
+        desktopName = "Stardrop";
+        exec = "stardrop --nxm %u";
+        icon = "stardrop";
+        comment = meta.description;
+        categories = [ "Game" ];
+        startupWMClass = "stardrop";
+        mimeTypes = [ "x-scheme-handler/nxm" ];
+      })
+    ];
+  };
+
+  meta = {
+    description = "Open-source, cross-platform mod manager for the game Stardew Valley";
+    homepage = "https://github.com/Floogen/Stardrop";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      sofiedotcafe
+      adda
+    ];
+    platforms = lib.platforms.all;
+  };
+
+  fhs = buildFHSEnv (
+    appimageTools.defaultFhsEnvArgs
+    // {
+      inherit pname version meta;
+      runScript = writeShellScript "stardrop-wrapper.sh" ''
+        exec ${unwrapped}/bin/Stardrop "$@"
+      '';
+
+      extraInstallCommands = ''
+        cp -r ${unwrapped}/share $out/share
+      '';
+    }
+  );
+
+in
+fhs
diff --git a/pkgs/by-name/st/stardrop/stardrop.ico b/pkgs/by-name/st/stardrop/stardrop.ico
new file mode 100644
index 0000000000000000000000000000000000000000..b4b4c0337c8cc13317c9260f7cc4dbc55cdc56f2
GIT binary patch
literal 6533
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
V`SE0F(=*VNi>Irf%Q~loCIGE*H=qCj

literal 0
HcmV?d00001

