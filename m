From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube-viewer: init at 1.8.6
Date: Thu, 08 Feb 2024 00:00:36 +0000
Message-ID: <286986.c1933137409@nixpkgs.nixlore.dev>
In-Reply-To: <286986@nixpkgs.nixlore.dev>
References: <286986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286986#issuecomment-1933137409
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just interesting project i wanted to test with `nixpkgs-review pr $number`. The results:

```
$ peertube-viewer-rs --instance https://pony.tube
# picked video number and enter
Unexpected error: Unable to launch video
This is likely an error with peertube-viewer-rs.

If you believe that this is a bug from peertube-viewer-rs, please file a bug report at:
https://gitlab.com/peertube-viewer/peertube-viewer-rs/-/issues

With the following information (you might want to anonymise it before sending it):
VideoLaunch(Os { code: 2, kind: NotFound, message: "No such file or directory" })
On instance: https://pony.tube
```

media player was missing in my scenario (lol i don't have video player 🤓 )

---

```
$ peertube-viewer-rs --instance https://pony.tube --player mpv
# selected video and got
[ytdl_hook]  
[ytdl_hook] youtube-dl failed: not found or not enough permissions 
Failed to recognize file format.
```

That was after installing a media player, seems missing as runtime dependency. Is there any way to manually point it or it's up to end user? @cab404 

---

After installing a media player (`mpv`) and `youtube-dl` it's working

As @cab404 said, please add meta 🙂
