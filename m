From: "Airradda" <Airradda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_Grayjay_5_=E2=86=92_7?=
Date: Sun, 04 May 2025 04:40:16 +0000
Message-ID: <404048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404048
X-GitHub-Login: Airradda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Package name

Grayjay

### Upstream version

7

### Nixpkgs version

5

### Changelog

  5->6
```
Features:

 - Remote Sync Support
 - Upgraded Sync protocol (Requires update of all devices)
 - Experimental SubsExchange now available opt-in on desktop
 - Add to Queue quick button on content feeds (Home/Subs/etc)
 - Subtitles are now exported for download unmuxed streams (eg. Youtube)
 - About page implemented
 - Watchtime metrics setting now implemented (can be enabled in settings)
 - Subscriptions channel details are now slowly updated in background, this may fix outdated images, names, and such overtime.
 - Player now shows a thumbnail when playing audio-only media
 - Playlist view now has filtering
 - Playlists page now has filtering/sorting
 - Setting to prioritise original audio now available in desktop

Improvements:
 - Improved download stability
 - Improved toast system, showing multiple at the same time
 - Improved plugin compatibility for request modifiers (fixes some plugins)
 - Improved threading
 - Improved subscription group image handling
 - Improved image loading
 - Plugins are now checked for updates on enable if they weren't already
 - Downloads are now cleaned up on startup (delete unused files)
 - Plugin order is now properly enforced, and can now be changed by dragging on sources page
 - Hiding unused settings
 - Sidebar more responsive
 - Improved ability to find required files for startup.
 - Subscriptions page is now loaded more lazily to improve responsiveness api
 - Casting disconnect now shows a reconnection dialog
 - FCast disconnects now if the device stops responding to pings (make sure your receivers are updated) 
 - Upgraded to .NET 9

Fixes:
 - Serialization fixes for sync
 - Fix export open issue for exports with spaces (properly escape args)
 - Fix plugin compatibility regarding content types that broke some plugins
 - Fix issue where subs cache not shown while loading
 - Playback tracking fix (wrong magnitude)
 - Fixes to live chat, disabled livechat for some platforms (as it requires a bit more work, eg. Kick).
 - Download page layout fixes
 - Fix issue where plugin default settings were not properly being applied
```
  6->7
```
Improvements:

 - Improved sync UI and feedback
 - Improved base64 robustness solving several encryption related issues
 - Sync is now disabled by default and users are prompted to enable it on the sync page
 - Show a warning when the sync server socket failed to start
 - Improved HLS byte range parsing to be able to work with larger numbers
 - Added UI to indicate when the public key is corrupt in the pairing UI
 - More robust Directories and Logger initialization
 - Subtitles for merged dash sources

Fixes:
 - Fixed login for some edge cases
 - Fixed issue for casting to a IPv6 device with a scope id
 - Fixed flow to connect pair sync from desktop
 - Hide download button on live content
 - Implemented backoff for sync server connection
 - Fixed send as Gzip
 - Fix race condition causing watch later to be re-added when removed when using sync
 - Fixed Headless mode not working
 - Hide bitrate when bitrate is unknown
 - Fixed subscription group edit overlay buttons not working
```
### Additional context

I have tried to update this myself using `nix-update` but it failed with a `json.decoder.JSONDecodeError: Expecting value: line 1 column 1 (char 0)` error. I also tried to manually update it, however it was also having issues as something is requiring DotNet9 and is not resolved by bumping [Line 116](https://github.com/NixOS/nixpkgs/blob/6b1c028bce9c89e9824cde040d6986d428296055/pkgs/by-name/gr/grayjay/package.nix#L116). I am unsure how to begin to update and fix this myself so I have decided to make this update request. If someone has suggestion on where and how to start I am happy to try and get this updated, though I will be unavailable to do so until Monday.

### Notify maintainers

@samfundev

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404048
