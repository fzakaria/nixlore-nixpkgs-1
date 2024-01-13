From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seq66: fix build against `gcc-13`
Date: Sat, 13 Jan 2024 22:18:54 +0000
Message-ID: <280768.r1820109047@nixpkgs.nixlore.dev>
In-Reply-To: <280768@nixpkgs.nixlore.dev>
References: <280768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280768#pullrequestreview-1820109047
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the qt-wrapper is an improvement but it fails to find a sound device -- pulse audio would work -- but there is no plugin located under `/nix/store/bzjr9mcffxbvhi4h2r43canrr83mi876-alsa-lib-1.2.9`
```console
[No 'rc' file, will create qseq66.rc / ctrl / midi]
[No 'usr' file, will create /home/anna/.config/seq66/qseq66.usr]
Cannot connect to server socket err = No such file or directory
Cannot connect to server request channel
jack server is not running or cannot be started
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock
? JACK server not running?
? JACK server not running?
[? rtmidi_info: no system support for specified API]
ALSA lib conf.c:4005:(snd_config_hooks_call) Cannot open shared library libasound_module_conf_pulse.so (/nix/store/bzjr9mcffxbvhi4h2r43canrr83mi876-alsa-lib-1.2.9/lib/alsa-lib/libasound_module_conf_pulse.so: cannot open shared object file: No such file or directory)
ALSA lib seq.c:935:(snd_seq_open_noupdate) Unknown SEQ default
? error opening ALSA sequencer client
terminate called after throwing an instance of 'seq66::rterror'
  what():  no rtmidi API support found
[1]    888823 IOT instruction (core dumped)  result/bin/qseq66
```
