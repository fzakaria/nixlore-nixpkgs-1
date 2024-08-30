From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nesting: init at 0.3.0
Date: Fri, 30 Aug 2024 02:38:51 +0000
Message-ID: <338281.c2319729773@nixpkgs.nixlore.dev>
In-Reply-To: <338281@nixpkgs.nixlore.dev>
References: <338281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338281#issuecomment-2319729773
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking around at some other packages for reference:

* [Search](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+apple_sdk&type=code)
* [rustmission](https://github.com/NixOS/nixpkgs/blob/0721823d6c81b2a3dedbb1ed1c1eed9e4715484e/pkgs/by-name/ru/rustmission/package.nix#L25-L30)

Looks like I need to add a `buildInput` for the appropriate Xcode framework.

This is likely the one I need:

https://github.com/NixOS/nixpkgs/blob/0721823d6c81b2a3dedbb1ed1c1eed9e4715484e/pkgs/os-specific/darwin/apple-sdk-12.3/frameworks/public.nix#L203

With this in the package:
```nix
{
  lib,
  darwin,
  stdenv,
  # ...
}:

buildGoModule rec {
  pname = "nesting";
  version = "0.2.2-dev";

  src = fetchFromGitLab {
    owner = "gitlab-org/fleeting";
    repo = "nesting";
    rev = "72e7d53e8567d950e4d29fd1f2e94507e92b482e";
    hash = "sha256-p9al3N5DdNC/e/DF5M9RgJgYOnNfHTyt47vP2rTe7I8=";
  };

  vendorHash = "sha256-3c2qemiBwiXTHIu52YOr9yAZLDQuhdthvvhMgfK7EZc=";

  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk_12_3.frameworks.Virtualization ];

  # ...
}
```
We get further again, but still run into an error.

  `nix-build -A nesting`
```shell
Running phase: buildPhase
install: skipping file '/dev/fd/63', as it was replaced while being copied
Building subPackage ./cmd/nesting
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:32:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacGraphicsDisplayConfiguration.h:10:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/AppKit.h:15:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSActionCell.h:8:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSCell.h:11:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSText.h:9:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSView.h:19:
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSResponder.h:20:1: error: unknown type name 'NS_SWIFT_UI_ACTOR'
NS_SWIFT_UI_ACTOR
^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:32:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacGraphicsDisplayConfiguration.h:10:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/AppKit.h:15:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSActionCell.h:8:
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSCell.h:98:1: error: unknown type name 'NS_SWIFT_UI_ACTOR'
NS_SWIFT_UI_ACTOR
^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:32:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacGraphicsDisplayConfiguration.h:10:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/AppKit.h:16:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSAlert.h:11:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSApplication.h:14:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSUserActivity.h:11:
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSDocument.h:88:1: error: unknown type name 'NS_SWIFT_UI_ACTOR'
NS_SWIFT_UI_ACTOR
^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:32:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacGraphicsDisplayConfiguration.h:10:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/AppKit.h:16:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSAlert.h:12:
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSHelpManager.h:25:1: error: unknown type name 'NS_SWIFT_UI_ACTOR'
NS_SWIFT_UI_ACTOR
^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:32:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacGraphicsDisplayConfiguration.h:10:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/AppKit.h:16:
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSAlert.h:44:1: error: unknown type name 'NS_SWIFT_UI_ACTOR'
NS_SWIFT_UI_ACTOR
^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:32:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacGraphicsDisplayConfiguration.h:10:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/AppKit.h:24:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSCandidateListTouchBarItem.h:8:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSTouchBar.h:8:
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSTouchBarItem.h:26:42: error: unknown type name 'NS_SWIFT_UI_ACTOR'
API_AVAILABLE(macos(10.12.2), ios(13.0)) NS_SWIFT_UI_ACTOR
                                         ^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:32:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacGraphicsDisplayConfiguration.h:10:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/AppKit.h:24:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSCandidateListTouchBarItem.h:8:
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSTouchBar.h:20:42: error: unknown type name 'NS_SWIFT_UI_ACTOR'
API_AVAILABLE(macos(10.12.2), ios(13.0)) NS_SWIFT_UI_ACTOR
                                         ^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:32:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacGraphicsDisplayConfiguration.h:10:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/AppKit.h:33:
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSColorSampler.h:29:122: error: expected ':'
- (void)showSamplerWithSelectionHandler:(void (^)(NSColor * _Nullable selectedColor))selectionHandler NS_SWIFT_ASYNC_NAME(sample());
                                                                                                                         ^
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSColorSampler.h:29:122: error: expected ';' after method prototype
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:32:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacGraphicsDisplayConfiguration.h:10:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/AppKit.h:66:
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSDocumentController.h:20:1: error: unknown type name 'NS_SWIFT_UI_ACTOR'
NS_SWIFT_UI_ACTOR
^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:32:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacGraphicsDisplayConfiguration.h:10:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/AppKit.h:80:
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSGestureRecognizer.h:34:29: error: unknown type name 'NS_SWIFT_UI_ACTOR'
API_AVAILABLE(macos(10.10)) NS_SWIFT_UI_ACTOR
                            ^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:32:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacGraphicsDisplayConfiguration.h:10:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/AppKit.h:96:
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSScrubber.h:70:31: error: unknown type name 'NS_SWIFT_UI_ACTOR'
API_AVAILABLE(macos(10.12.2)) NS_SWIFT_UI_ACTOR
                              ^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:32:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacGraphicsDisplayConfiguration.h:10:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/AppKit.h:98:
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSScrubberLayout.h:41:31: error: unknown type name 'NS_SWIFT_UI_ACTOR'
API_AVAILABLE(macos(10.12.2)) NS_SWIFT_UI_ACTOR
                              ^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:32:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacGraphicsDisplayConfiguration.h:10:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/AppKit.h:100:
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSSliderAccessory.h:19:40: error: unknown type name 'NS_SWIFT_UI_ACTOR'
API_AVAILABLE(macos(10.12), ios(13.0)) NS_SWIFT_UI_ACTOR
                                       ^
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSSliderAccessory.h:42:40: error: unknown type name 'NS_SWIFT_UI_ACTOR'
API_AVAILABLE(macos(10.12), ios(13.0)) NS_SWIFT_UI_ACTOR
                                       ^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:32:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacGraphicsDisplayConfiguration.h:10:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/AppKit.h:108:
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSPageLayout.h:17:1: error: unknown type name 'NS_SWIFT_UI_ACTOR'
NS_SWIFT_UI_ACTOR
^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:32:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacGraphicsDisplayConfiguration.h:10:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/AppKit.h:115:
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSPrintOperation.h:41:1: error: unknown type name 'NS_SWIFT_UI_ACTOR'
NS_SWIFT_UI_ACTOR
^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:32:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacGraphicsDisplayConfiguration.h:10:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/AppKit.h:116:
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSPrintPanel.h:73:1: error: unknown type name 'NS_SWIFT_UI_ACTOR'
NS_SWIFT_UI_ACTOR
^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:32:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacGraphicsDisplayConfiguration.h:10:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/AppKit.h:118:
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSPDFPanel.h:23:28: error: unknown type name 'NS_SWIFT_UI_ACTOR'
API_AVAILABLE(macos(10.9)) NS_SWIFT_UI_ACTOR
                           ^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:32:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacGraphicsDisplayConfiguration.h:10:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/AppKit.h:133:
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSGridView.h:100:29: error: unknown type name 'NS_SWIFT_UI_ACTOR'
API_AVAILABLE(macos(10.12)) NS_SWIFT_UI_ACTOR
                            ^
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSGridView.h:123:29: error: unknown type name 'NS_SWIFT_UI_ACTOR'
API_AVAILABLE(macos(10.12)) NS_SWIFT_UI_ACTOR
                            ^
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSGridView.h:143:29: error: unknown type name 'NS_SWIFT_UI_ACTOR'
API_AVAILABLE(macos(10.12)) NS_SWIFT_UI_ACTOR
                            ^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:32:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacGraphicsDisplayConfiguration.h:10:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/AppKit.h:145:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSTrackingSeparatorToolbarItem.h:8:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSToolbarItem.h:15:
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSToolbar.h:33:26: error: unknown type name 'NS_SWIFT_UI_ACTOR'
API_AVAILABLE(ios(13.0)) NS_SWIFT_UI_ACTOR
                         ^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:32:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacGraphicsDisplayConfiguration.h:10:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/AppKit.h:145:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSTrackingSeparatorToolbarItem.h:8:
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSToolbarItem.h:33:26: error: unknown type name 'NS_SWIFT_UI_ACTOR'
API_AVAILABLE(ios(13.0)) NS_SWIFT_UI_ACTOR
                         ^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:32:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacGraphicsDisplayConfiguration.h:10:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/AppKit.h:197:
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h:193:40: error: expected ';' at end of declaration list
@property (nullable, weak) NSView *view NS_SWIFT_UI_ACTOR API_DEPRECATED("", macos(10.0,10.14));
                                       ^
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h:193:41: error: unknown type name 'NS_SWIFT_UI_ACTOR'
@property (nullable, weak) NSView *view NS_SWIFT_UI_ACTOR API_DEPRECATED("", macos(10.0,10.14));
                                        ^
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h:194:58: error: expected ':'
- (void)setView:(nullable NSView *)view NS_SWIFT_UI_ACTOR API_DEPRECATED("Use NSOpenGLView to provide OpenGL content in a Cocoa app.", macos(10.0,10.14));
                                                         ^
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h:202:15: error: expected ';' after method prototype
- (void)update NS_SWIFT_UI_ACTOR;
              ^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:32:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacGraphicsDisplayConfiguration.h:10:
In file included from /nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/AppKit.h:267:
/nix/store/13v0wf4bvdnpm0ndi89agjx328nvl1ii-apple-framework-AppKit-12.3/Library/Frameworks/AppKit.framework/Headers/NSTextContentManager.h:93:108: error: expected ':'
- (void)performEditingTransactionUsingBlock:(void (NS_NOESCAPE ^) (void))transaction NS_SWIFT_DISABLE_ASYNC;
                                                                                                           ^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:37:
/nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacOSInstaller.h:111:106: error: expected ';' after method prototype
- (void)installWithCompletionHandler:(void(^)(NSError * _Nullable))completionHandler NS_REFINED_FOR_SWIFT NS_SWIFT_ASYNC_NAME(install());
                                                                                                         ^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:38:
/nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacOSRestoreImage.h:45:158: error: expected ';' after method prototype
+ (void)loadFileURL:(NSURL *)fileURL completionHandler:(void (^)(VZMacOSRestoreImage * _Nullable, NSError * _Nullable))completionHandler NS_REFINED_FOR_SWIFT NS_SWIFT_ASYNC_NAME(image(from:));
                                                                                                                                                             ^
/nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZMacOSRestoreImage.h:60:153: error: expected ';' after method prototype
+ (void)fetchLatestSupportedWithCompletionHandler:(void (^)(VZMacOSRestoreImage * _Nullable, NSError * _Nullable))completionHandler NS_REFINED_FOR_SWIFT NS_SWIFT_ASYNC_NAME(getter:latestSupported());
                                                                                                                                                        ^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:65:
/nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketDevice.h:55:180: error: expected ';' after method prototype
- (void)connectToPort:(uint32_t)port completionHandler:(void (^)(VZVirtioSocketConnection * _Nullable connection, NSError * _Nullable error))completionHandler NS_REFINED_FOR_SWIFT NS_SWIFT_ASYNC_NAME(connect(toPort:));
                                                                                                                                                                                   ^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:74:
/nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachine.h:178:116: error: expected ';' after method prototype
- (void)startWithCompletionHandler:(void (^)(NSError * _Nullable errorOrNil))completionHandler NS_REFINED_FOR_SWIFT NS_SWIFT_ASYNC_NAME(start());
                                                                                                                   ^
/nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachine.h:198:116: error: expected ';' after method prototype
- (void)pauseWithCompletionHandler:(void (^)(NSError * _Nullable errorOrNil))completionHandler NS_REFINED_FOR_SWIFT NS_SWIFT_ASYNC_NAME(pause());
                                                                                                                   ^
/nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachine.h:207:117: error: expected ';' after method prototype
- (void)resumeWithCompletionHandler:(void (^)(NSError * _Nullable errorOrNil))completionHandler NS_REFINED_FOR_SWIFT NS_SWIFT_ASYNC_NAME(resume());
                                                                                                                    ^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:77:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachineView.h:8:
In file included from /nix/store/8j81hbhlljd9ijr3rpyv54hgr693lapn-apple-framework-Cocoa-12.3/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:14:
In file included from /nix/store/6b2r88cqqnkfp4pfwgjshpkwdns9sc4z-apple-framework-CoreData-12.3/Library/Frameworks/CoreData.framework/Headers/CoreData.h:29:
/nix/store/6b2r88cqqnkfp4pfwgjshpkwdns9sc4z-apple-framework-CoreData-12.3/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreCoordinator.h:215:241: error: expected ';' after method prototype
- (void)addPersistentStoreWithDescription:(NSPersistentStoreDescription *)storeDescription completionHandler:(void (^)(NSPersistentStoreDescription *, NSError * _Nullable))block API_AVAILABLE(macosx(10.12),ios(10.0),tvos(10.0),watchos(3.0)) NS_SWIFT_DISABLE_ASYNC;
                                                                                                                                                                                                                                                ^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:77:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachineView.h:8:
In file included from /nix/store/8j81hbhlljd9ijr3rpyv54hgr693lapn-apple-framework-Cocoa-12.3/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:14:
In file included from /nix/store/6b2r88cqqnkfp4pfwgjshpkwdns9sc4z-apple-framework-CoreData-12.3/Library/Frameworks/CoreData.framework/Headers/CoreData.h:56:
/nix/store/6b2r88cqqnkfp4pfwgjshpkwdns9sc4z-apple-framework-CoreData-12.3/Library/Frameworks/CoreData.framework/Headers/NSPersistentContainer.h:42:142: error: expected ':'
- (void)loadPersistentStoresWithCompletionHandler:(void (^)(NSPersistentStoreDescription *, NSError * _Nullable))block NS_SWIFT_DISABLE_ASYNC;
                                                                                                                                             ^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:10:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h:77:
In file included from /nix/store/8blj3gfdr5b9466h23qmp7lw6smvqwws-apple-framework-Virtualization-12.3/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachineView.h:8:
In file included from /nix/store/8j81hbhlljd9ijr3rpyv54hgr693lapn-apple-framework-Cocoa-12.3/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:14:
In file included from /nix/store/6b2r88cqqnkfp4pfwgjshpkwdns9sc4z-apple-framework-CoreData-12.3/Library/Frameworks/CoreData.framework/Headers/CoreData.h:63:
In file included from /nix/store/6b2r88cqqnkfp4pfwgjshpkwdns9sc4z-apple-framework-CoreData-12.3/Library/Frameworks/CoreData.framework/Headers/NSPersistentCloudKitContainerOptions.h:12:
/nix/store/9qlnyydhjqbgbph21rnxmzgh85cp7gyz-apple-framework-CloudKit-12.3/Library/Frameworks/CloudKit.framework/Headers/CKDatabase.h:40:171: error: expected ':'
- (void)fetchRecordWithID:(CKRecordID *)recordID completionHandler:(void (^)(CKRecord * _Nullable record, NSError * _Nullable error))completionHandler NS_SWIFT_ASYNC_NAME(record(for:));
                                                                                                                                                                          ^
/nix/store/9qlnyydhjqbgbph21rnxmzgh85cp7gyz-apple-framework-CloudKit-12.3/Library/Frameworks/CloudKit.framework/Headers/CKDatabase.h:40:171: error: expected ';' after method prototype
/nix/store/9qlnyydhjqbgbph21rnxmzgh85cp7gyz-apple-framework-CloudKit-12.3/Library/Frameworks/CloudKit.framework/Headers/CKDatabase.h:42:176: error: expected ':'
- (void)deleteRecordWithID:(CKRecordID *)recordID completionHandler:(void (^)(CKRecordID * _Nullable recordID, NSError * _Nullable error))completionHandler NS_SWIFT_ASYNC_NAME(deleteRecord(withID:));
                                                                                                                                                                               ^
/nix/store/9qlnyydhjqbgbph21rnxmzgh85cp7gyz-apple-framework-CloudKit-12.3/Library/Frameworks/CloudKit.framework/Headers/CKDatabase.h:42:176: error: expected ';' after method prototype
/nix/store/9qlnyydhjqbgbph21rnxmzgh85cp7gyz-apple-framework-CloudKit-12.3/Library/Frameworks/CloudKit.framework/Headers/CKDatabase.h:56:167: error: expected ':'
- (void)fetchAllRecordZonesWithCompletionHandler:(void (^)(NSArray<CKRecordZone *> * _Nullable zones, NSError * _Nullable error))completionHandler NS_SWIFT_ASYNC_NAME(allRecordZones());
                                                                                                                                                                      ^
/nix/store/9qlnyydhjqbgbph21rnxmzgh85cp7gyz-apple-framework-CloudKit-12.3/Library/Frameworks/CloudKit.framework/Headers/CKDatabase.h:56:167: error: expected ';' after method prototype
/nix/store/9qlnyydhjqbgbph21rnxmzgh85cp7gyz-apple-framework-CloudKit-12.3/Library/Frameworks/CloudKit.framework/Headers/CKDatabase.h:57:179: error: expected ':'
- (void)fetchRecordZoneWithID:(CKRecordZoneID *)zoneID completionHandler:(void (^)(CKRecordZone * _Nullable zone, NSError * _Nullable error))completionHandler NS_SWIFT_ASYNC_NAME(recordZone(for:));
                                                                                                                                                                                  ^
/nix/store/9qlnyydhjqbgbph21rnxmzgh85cp7gyz-apple-framework-CloudKit-12.3/Library/Frameworks/CloudKit.framework/Headers/CKDatabase.h:57:179: error: expected ';' after method prototype
/nix/store/9qlnyydhjqbgbph21rnxmzgh85cp7gyz-apple-framework-CloudKit-12.3/Library/Frameworks/CloudKit.framework/Headers/CKDatabase.h:59:184: error: expected ':'
- (void)deleteRecordZoneWithID:(CKRecordZoneID *)zoneID completionHandler:(void (^)(CKRecordZoneID * _Nullable zoneID, NSError * _Nullable error))completionHandler NS_SWIFT_ASYNC_NAME(deleteRecordZone(withID:));
                                                                                                                                                                                       ^
/nix/store/9qlnyydhjqbgbph21rnxmzgh85cp7gyz-apple-framework-CloudKit-12.3/Library/Frameworks/CloudKit.framework/Headers/CKDatabase.h:59:184: error: expected ';' after method prototype
/nix/store/9qlnyydhjqbgbph21rnxmzgh85cp7gyz-apple-framework-CloudKit-12.3/Library/Frameworks/CloudKit.framework/Headers/CKDatabase.h:63:242: error: expected ';' after method prototype
- (void)fetchSubscriptionWithID:(CKSubscriptionID)subscriptionID completionHandler:(void (^)(CKSubscription * _Nullable subscription, NSError * _Nullable error))completionHandler API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0)) NS_REFINED_FOR_SWIFT_ASYNC(2);
                                                                                                                                                                                                                                                 ^
/nix/store/9qlnyydhjqbgbph21rnxmzgh85cp7gyz-apple-framework-CloudKit-12.3/Library/Frameworks/CloudKit.framework/Headers/CKDatabase.h:64:222: error: expected ';' after method prototype
- (void)fetchAllSubscriptionsWithCompletionHandler:(void (^)(NSArray<CKSubscription *> * _Nullable subscriptions, NSError * _Nullable error))completionHandler API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0)) NS_SWIFT_ASYNC_NAME(allSubscriptions());
                                                                                                                                                                                                                             ^
/nix/store/9qlnyydhjqbgbph21rnxmzgh85cp7gyz-apple-framework-CloudKit-12.3/Library/Frameworks/CloudKit.framework/Headers/CKDatabase.h:66:245: error: expected ';' after method prototype
- (void)deleteSubscriptionWithID:(CKSubscriptionID)subscriptionID completionHandler:(void (^)(CKSubscriptionID _Nullable subscriptionID, NSError * _Nullable error))completionHandler API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0)) NS_REFINED_FOR_SWIFT_ASYNC(2);
                                                                                                                                                                                                                                                    ^
51 errors generated.
error: builder for '/nix/store/1lnrgpls597h5262bdykxmsjhd1jj2m1-nesting-0.2.2-dev.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/9qlnyydhjqbgbph21rnxmzgh85cp7gyz-apple-framework-CloudKit-12.3/Library/Frameworks/CloudKit.framework/Headers/CKDatabase.h:63:242: error: expected ';' after method prototype
       > - (void)fetchSubscriptionWithID:(CKSubscriptionID)subscriptionID completionHandler:(void (^)(CKSubscription * _Nullable subscription, NSError * _Nullable error))completionHandler API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0)) NS_REFINED_FOR_SWIFT_ASYNC(2);
       >                                                                                                                                                                                                                                                  ^
       > /nix/store/9qlnyydhjqbgbph21rnxmzgh85cp7gyz-apple-framework-CloudKit-12.3/Library/Frameworks/CloudKit.framework/Headers/CKDatabase.h:64:222: error: expected ';' after method prototype
       > - (void)fetchAllSubscriptionsWithCompletionHandler:(void (^)(NSArray<CKSubscription *> * _Nullable subscriptions, NSError * _Nullable error))completionHandler API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0)) NS_SWIFT_ASYNC_NAME(allSubscriptions());
       >                                                                                                                                                                                                                              ^
       > /nix/store/9qlnyydhjqbgbph21rnxmzgh85cp7gyz-apple-framework-CloudKit-12.3/Library/Frameworks/CloudKit.framework/Headers/CKDatabase.h:66:245: error: expected ';' after method prototype
       > - (void)deleteSubscriptionWithID:(CKSubscriptionID)subscriptionID completionHandler:(void (^)(CKSubscriptionID _Nullable subscriptionID, NSError * _Nullable error))completionHandler API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0)) NS_REFINED_FOR_SWIFT_ASYNC(2);
       >                                                                                                                                                                                                                                                     ^
       > 51 errors generated.
       For full logs, run 'nix log /nix/store/1lnrgpls597h5262bdykxmsjhd1jj2m1-nesting-0.2.2-dev.drv'.
```
