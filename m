From: "ChrisOboe" <ChrisOboe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: slimserver isn't working with tidal plugin
Date: Sun, 03 Dec 2023 14:33:20 +0000
Message-ID: <271880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271880
X-GitHub-Login: ChrisOboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I try to use slimserver with the tidal plugin. 
Slimserver looks normally (e.g the webui works), but it spams the log with 

```
Dez 03 15:08:21 chump slimserver[1226346]: ; fh=Slim::Networking::Async::Socket::HTTPS=GLOB(0x8e7d560)
Dez 03 15:08:21 chump slimserver[1226346]: [23-12-03 15:08:21.5782] Slim::Networking::IO::Select::__ANON__ (130) Error: Select task failed calling Slim::Networking::Async::HTTP::_http_read_body: Can't locate object method "_scan" via package "Audio::Scan" at /nix/store/g35r8mg97wnr6cyi0kkn905zx5qf24ma-perl5.38.0-slimserver-8.3.1/lib/Audio/Scan.pm line 106.
Dez 03 15:08:21 chump slimserver[1226346]: ; fh=Slim::Networking::Async::Socket::HTTPS=GLOB(0x8e7d560)
Dez 03 15:08:21 chump slimserver[1226346]: [23-12-03 15:08:21.5908] Slim::Networking::IO::Select::__ANON__ (130) Error: Select task failed calling Slim::Networking::Async::HTTP::_http_read_body: Can't locate object method "_scan" via package "Audio::Scan" at /nix/store/g35r8mg97wnr6cyi0kkn905zx5qf24ma-perl5.38.0-slimserver-8.3.1/lib/Audio/Scan.pm line 106.
Dez 03 15:08:21 chump slimserver[1226346]: ; fh=Slim::Networking::Async::Socket::HTTPS=GLOB(0x8e7d560)
Dez 03 15:08:21 chump slimserver[1226346]: [23-12-03 15:08:21.6032] Slim::Networking::IO::Select::__ANON__ (130) Error: Select task failed calling Slim::Networking::Async::HTTP::_http_read_body: Can't locate object method "_scan" via package "Audio::Scan" at /nix/store/g35r8mg97wnr6cyi0kkn905zx5qf24ma-perl5.38.0-slimserver-8.3.1/lib/Audio/Scan.pm line 106.
Dez 03 15:08:21 chump slimserver[1226346]: ; fh=Slim::Networking::Async::Socket::HTTPS=GLOB(0x8e7d560)
```
and squeezelite isn't outputting any audio when i try to play something (without any error logs)

### Steps To Reproduce
Steps to reproduce the behavior:
1. install and run slimserver
2. configure the tidal plugin
3. install and run squeezelite
4. try to play something

### Expected behavior
I expect listening to audio but it just keeps silent. 

### Additional context
~~I'm not 100% sure if it's related to the tidal plugin. I just don't have a different audio provider to test with.~~
The logspam only starts as soon as i try to play something. But then it never stops even if i disconnect all players. 

### Notify maintainers
@adamcstephens @jecaro 


---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271880
