From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_plugdata_0.8.0_=E2=86=92_0.8.3?=
Date: Tue, 09 Apr 2024 05:43:38 +0000
Message-ID: <302541.c2044189547@nixpkgs.nixlore.dev>
In-Reply-To: <302541@nixpkgs.nixlore.dev>
References: <302541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302541#issuecomment-2044189547
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried getting this on the latest plugdata version before (back when it was 0.8.1), but I always get errors in the linking phase, like so:
```
/nix/store/...-binutils-2.41/bin/ld: <artificial>:(.text+0x616): undefined reference to `juce::Identifier::~Identifier()'
/nix/store/...-binutils-2.41/bin/ld: <artificial>:(.text+0x61e): undefined reference to `juce::ValueTree::~ValueTree()'
/nix/store/...-binutils-2.41/bin/ld: <artificial>:(.text+0x628): undefined reference to `juce::ValueTree::removeAllChildren(juce::UndoManager*)'
/nix/store/...-binutils-2.41/bin/ld: <artificial>:(.text+0x62f): undefined reference to `juce::PluginHostType::jucePlugInClientCurrentWrapperType'
/nix/store/...-binutils-2.41/bin/ld: <artificial>:(.text+0x63f): undefined reference to `juce::JUCEApplicationBase::appInstance'
/nix/store/...-binutils-2.41/bin/ld: <artificial>:(.text+0x652): undefined reference to `typeinfo for juce::JUCEApplicationBase'
/nix/store/...-binutils-2.41/bin/ld: <artificial>:(.text+0x6d7): undefined reference to `juce::String::String(juce::String const&)'
/nix/store/...-binutils-2.41/bin/ld: <artificial>:(.text+0x6e8): undefined reference to `juce::String::String(juce::String const&)'
/nix/store/...-binutils-2.41/bin/ld: <artificial>:(.text+0x72b): undefined reference to `juce::Identifier::Identifier(char const*)'
/nix/store/...-binutils-2.41/bin/ld: <artificial>:(.text+0x736): undefined reference to `juce::ValueTree::ValueTree(juce::Identifier const&)'
/nix/store/...-binutils-2.41/bin/ld: <artificial>:(.text+0x73e): undefined reference to `juce::Identifier::~Identifier()'
/nix/store/...-binutils-2.41/bin/ld: <artificial>:(.text+0x749): undefined reference to `juce::var::var(juce::String const&)'
/nix/store/...-binutils-2.41/bin/ld: <artificial>:(.text+0x758): undefined reference to `juce::Identifier::Identifier(char const*)'
/nix/store/...-binutils-2.41/bin/ld: <artificial>:(.text+0x768): undefined reference to `juce::ValueTree::setProperty(juce::Identifier const&, juce::var const&, juce::UndoManager*)'
/nix/store/...-binutils-2.41/bin/ld: <artificial>:(.text+0x770): undefined reference to `juce::Identifier::~Identifier()'
/nix/store/...-binutils-2.41/bin/ld: <artificial>:(.text+0x778): undefined reference to `juce::var::~var()'
/nix/store/...-binutils-2.41/bin/ld: <artificial>:(.text+0x784): undefined reference to `juce::var::var(juce::String const&)'
```
(I got this by just changing the version to `0.8.3` and updating the hash to `sha256-dDItBJJJKddxaFYPashD36FQWnBomPexqoPyhFNybH0=`.)

I'd like to get this updated too, but I don't know how to proceed from here. It builds normally on my computer, just not with nixpkgs. Anyone have ideas for how to move forward with this?
