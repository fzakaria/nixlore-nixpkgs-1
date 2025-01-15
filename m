From: "tharakadesilva" <tharakadesilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xcrun breaks interactive applications
Date: Wed, 15 Jan 2025 17:28:02 +0000
Message-ID: <358795.c2593538884@nixpkgs.nixlore.dev>
In-Reply-To: <358795@nixpkgs.nixlore.dev>
References: <358795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358795#issuecomment-2593538884
X-GitHub-Login: tharakadesilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This happens because Nixpkgs' xcrun redirects stdout/stderr of the child process to a pipe. Apple's version probably doesn't.

I encountered a similar issue with Expo where stderr was being redirected to stdout (documented in [devenv#1668](https://github.com/cachix/devenv/issues/1668)). This fix will be helpful, thanks midchildan!

I'm also running into an issue with [this code](https://sourcegraph.com/github.com/software-mansion/radon-ide/-/blob/packages/vscode-extension/src/builders/buildIOS.ts?L206-223). The command output differs significantly between devshell and non-devshell environments, causing the [parsing logic](https://sourcegraph.com/github.com/software-mansion/radon-ide/-/blob/packages/vscode-extension/src/builders/buildIOS.ts?L225) to fail. For example, inside Nix, it prints a list of all configured simulators. The command run here is something like:

```
xcodebuild -workspace "/Users/.../ios/MyProject.xcworkspace" -scheme "Project" -sdk "iphonesimulator" -configuration "Debug" -showBuildSettings "-json"
```

I'm looking for recommendations on using Apple's native `xc*` commands instead of the Nix-provided versions in devshells. At this point, I'm willing to sacrifice the tools' hermiticity to ensure consistent behavior with the rest of the ecosystem built around it. Any help would be appreciated!

P.S. Apologies if this isn't the right place to ask. I tried getting guidance in the [Nix community forum](https://discourse.nixos.org/t/best-practices-for-expo-react-native-development-with-devenv/58776) but didn't receive a satisfactory answer. Others seem to be stuck with similar issues.
