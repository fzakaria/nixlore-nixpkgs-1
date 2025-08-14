From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No thumbnails for .kra (Krita) files
Date: Thu, 14 Aug 2025 17:08:52 +0000
Message-ID: <287003.c3189220605@nixpkgs.nixlore.dev>
In-Reply-To: <287003@nixpkgs.nixlore.dev>
References: <287003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287003#issuecomment-3189220605
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feels like something which should have been looked at and fixed a while ago, but, even I have no idea how one would make everything "just work", especially since multiple programs can sometimes conflict as multiple can try to make a thumbnail of a file. Though, to be fair, the last time that happened to me was back on Arch Linux over 5 years ago, and it only happened once.

Nevertheless, in my [./storage/file-utilities.nix](https://github.com/Atemo-C/NixOS-configuration/blob/main/storage/file-utilities.nix) module, I have basically every thumbnailing utility under the sun, but still somehow had many thumbnails missing. The most egregious one for me was missing audio file thumbnails, which I fixed in the same way mentioned above:

```nix
# ...

# Thumbnailing for audio files within Thunar.
(pkgs.writeTextFile {
	name = "audio-thumbnails";
	text = ''
		[Thumbnailer Entry]
		TryExec=ffmpeg
		Exec=sh -c "${pkgs.ffmpeg-full}/bin/ffmpeg -y -i %i %o -fs %s"
		MimeType=audio/mpeg
	'';
	destination = "/share/thumbnailers/ffmpegaudio.thumbnailer";
})

# ...
```

Since I switched to my brand new NixOS configuration, and am more careful about my system's functionality, I have noticed more and more of these paper cuts. Some are NixOS-specific, some are not, and some, like this thumbnailing one, are simply confusing to me.

I feel like, in an ideal world, when one installs a program that has thumbnailing capabilities, it would automatically enable thumbnail generation for the supported files (assuming the file manager's settings are set accordingly). Conflicting ones would ask the user, and/or use the first available thumbnailer.
