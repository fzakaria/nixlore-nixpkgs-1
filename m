From: "filips123" <filips123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: init at 2.11.1
Date: Sun, 28 Jan 2024 19:32:18 +0000
Message-ID: <263404.rc1468924620@nixpkgs.nixlore.dev>
In-Reply-To: <263404.patch.c3a1620624bc@nixpkgs.nixlore.dev>
References: <263404@nixpkgs.nixlore.dev> <263404.patch.c3a1620624bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263404#discussion_r1468924620
X-GitHub-Login: filips123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefoxpwa/package.nix b/pkgs/by-name/fi/firefoxpwa/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    description = "A tool to install, manage and use Progressive Web Apps (PWAs) in Mozilla Firefox";
> +    longDescription = ''
> +      To install it on NixOS, you need to add the following options:
> +        programs.firefox.nativeMessagingHosts.packages = [ pkgs.firefoxpwa ];
> +        environment.systemPackages = [ pkgs.firefoxpwa ];
> +      as it needs to be both in the PATH and in the nativeMessagingHosts
> +    '';
> +    homepage = "https://github.com/filips123/PWAsForFirefox";

```suggestion
    description = "A tool to install, manage and use Progressive Web Apps (PWAs) in Mozilla Firefox (native component)";
    longDescription = ''
      Progressive Web Apps (PWAs) are web apps that use web APIs and features along
      with progressive enhancement strategy to bring a native app-like user experience
      to cross-platform web applications. Although Firefox supports many of Progressive
      Web App APIs, it does not support functionality to install them as a standalone
      system app with an app-like experience.

      This project creates a custom modified Firefox runtime to allow websites to be
      installed as standalone apps and provides a console tool and browser extension
      to install, manage and use them.

      This package contains only the native part of the PWAsForFirefox project. You
      should also install the browser extension if you haven't already. You can download
      it from the [Firefox Add-ons](https://addons.mozilla.org/firefox/addon/pwas-for-firefox/)
      website.

      To install the package on NixOS, you need to add the following options:

      ```
      programs.firefox.nativeMessagingHosts.packages = [ pkgs.firefoxpwa ];
      environment.systemPackages = [ pkgs.firefoxpwa ];
      ```

      As it needs to be both in the `PATH` and in the `nativeMessagingHosts` to make it
      possible for the extension to detect and use it.
    '';
    homepage = "https://pwasforfirefox.filips.si/";
    changelog = "https://github.com/filips123/PWAsForFirefox/releases/tag/v${version}";
```

I've made a few changes to the meta details:

* I've added "native component" to the `description` to make it clear that this only contains the native parts of the project, and because I also the the same description for most other packages.
* I've extended `longDescription` to include the same description that is also used for most other PWAsForFirefox packages. Because `longDescription` supports markdown, I also converted the config snippet into code block, so it can render better. If the description is too long, I can also shorten it.
* I changed the homepage to the website and added a changelog link to GitHub releases.

I also have a question. I quickly checked available meta options for the package and found the [`mainProgram`](https://nixos.org/manual/nixpkgs/stable/#var-meta-mainProgram) option. So, should `mainProgram` in this case be set to `firefoxpwa`, or will `nix run` already execute it by default?
