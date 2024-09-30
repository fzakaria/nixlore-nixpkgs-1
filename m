From: "MartiniMoe" <MartiniMoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud Memories App logging multiple errors and automatic indexing does not work
Date: Mon, 30 Sep 2024 19:03:31 +0000
Message-ID: <345267.c2383949256@nixpkgs.nixlore.dev>
In-Reply-To: <345267@nixpkgs.nixlore.dev>
References: <345267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345267#issuecomment-2383949256
X-GitHub-Login: MartiniMoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mentioned line in `Exif.php` is:
```
self::$staticProc = proc_open(array_merge(self::getExiftool(), ['-stay_open', 'true', '-@', '-']), [
```
So maybe it has something to do with Exiftool? I tried adding
```
systemd.services."phpfpm-nextcloud" = {
  path = [ pkgs.exiftool ];
};
```
to my config, but the error persists. I'm not even sure if that is the right service and right way to configure the path?
