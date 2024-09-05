From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 05 Sep 2024 21:08:05 +0000
Message-ID: <331150.c2332632429@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2332632429
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! The author of https://github.com/AvaloniaUI/Avalonia/pull/16835 here.
I've actually also hit this issue when packaging an avalonia app in my local nixos config 😅

I've worked around it like so, but it's a dirty hack that can break on any .NET sdk update.
```nix
# Workaround https://github.com/AvaloniaUI/Avalonia/pull/16835
dotnetInstallFlags = [
  "-p:_CorePublishTargets=\"InjectAvaloniaXamlOutput;PrepareForPublish;ComputeAndCopyFilesToPublishDirectory;PublishItemsOutputGroup;\""
];
```

A more supported workaround would be to simply inject an `.targets` file to the projects that use older avalonia to replace the `InjectAvaloniaXamlOutput` target with updated code.

But the real solution is just not splitting the build/publish into two separate steps inside `buildDotnetModule`, we really could just do `publish` (without --no-build) and just not do `build`.
