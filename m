From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyboard-layout-editor: init at 0-unstable-2019-05-14
Date: Sun, 15 Dec 2024 13:22:49 +0000
Message-ID: <353165.rc1885703417@nixpkgs.nixlore.dev>
In-Reply-To: <353165.patch.8dcb1a613f1a@nixpkgs.nixlore.dev>
References: <353165@nixpkgs.nixlore.dev> <353165.patch.8dcb1a613f1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353165#discussion_r1885703417
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keyboard-layout-editor/package.nix b/pkgs/by-name/ke/keyboard-layout-editor/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  meta = {
> +    description = "Keyboard layout editor for XKB";
> +    homepage = "https://github.com/vgresak/keyboard-layout-editor";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ fliegendewurst ];
> +    mainProgram = "keyboard-layout-editor";
> +    platforms = jdk.meta.platforms;

Looks broken on aarch64-linux
```
error: builder for '/nix/store/plk833gv2sv7ysyyla450jrmgfqd0ary-keyboard-layout-editor-0-unstable-2019-05-14.drv' failed with exit code 1;
       last 25 log lines:
       >      Searched in the following locations:
       >          https://repo.maven.apache.org/maven2/org/openjfx/javafx-fxml/17/javafx-fxml-17-linux-aarch64.jar
       >    > Could not find javafx-controls-17-linux-aarch64.jar (org.openjfx:javafx-controls:17).
       >      Searched in the following locations:
       >          https://repo.maven.apache.org/maven2/org/openjfx/javafx-controls/17/javafx-controls-17-linux-aarch64.jar
       >    > Could not find javafx-graphics-17-linux-aarch64.jar (org.openjfx:javafx-graphics:17).
       >      Searched in the following locations:
       >          https://repo.maven.apache.org/maven2/org/openjfx/javafx-graphics/17/javafx-graphics-17-linux-aarch64.jar
       >    > Could not find javafx-base-17-linux-aarch64.jar (org.openjfx:javafx-base:17).
       >      Searched in the following locations:
       >          https://repo.maven.apache.org/maven2/org/openjfx/javafx-base/17/javafx-base-17-linux-aarch64.jar
       >
       > * Try:
       > > Run with --stacktrace option to get the stack trace.
       > > Run with --info or --debug option to get more log output.
       > > Run with --scan to get full insights.
       > > Get more help at https://help.gradle.org.
       >
       > Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.
       >
       > You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.
       >
       > For more on this, please refer to https://docs.gradle.org/8.10.2/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.
       >
       > BUILD FAILED in 10s
       For full logs, run 'nix log /nix/store/plk833gv2sv7ysyyla450jrmgfqd0ary-keyboard-layout-editor-0-unstable-2019-05-14.drv'.
```
