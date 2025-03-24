From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/etc: file content missing in generated erofs when using overlay
Date: Mon, 24 Mar 2025 13:54:18 +0000
Message-ID: <392109.c2748214467@nixpkgs.nixlore.dev>
In-Reply-To: <392109@nixpkgs.nixlore.dev>
References: <392109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392109#issuecomment-2748214467
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your kind reply. I know nothing about etc.overlay feature, but I'm just wondering does the line in etc-dump
```
/sudoers 781 100440 1 0 0 0 1.0 sudoers - -
```
looks like a correct result? because I think its nix store source path is missing here, while appears in the etc-json file, so it should looks like
```
/sudoers 781 100440 1 0 0 0 1.0 /nix/store/xxxxhashstrxxxx-sudoers - -
```
please correct me if I got it wrong :P

If the line in etc-dump is actually not right, maybe there's something wrong in the python script used to generate it. So maybe I can provide the origin etc-json file, to make the debug process easier. So the etc-json and etc-dump is in the attachment.

[n9wqbdwz4q5zv4kyrihxggnakl3vh6k6-etc-json.json](https://github.com/user-attachments/files/19430748/n9wqbdwz4q5zv4kyrihxggnakl3vh6k6-etc-json.json)

[7zrclhm261smhj278lmchl5ifimr26v8-etc-dump.txt](https://github.com/user-attachments/files/19430862/7zrclhm261smhj278lmchl5ifimr26v8-etc-dump.txt)

(I manually appended .json and .txt to the filenames to make my file picker can recognize them as files to upload)

> I'm not able to reproduce the issue after modifying nixpkgs' NixOS tests related to `/etc` overlay. Could you provide more details about your system configuration?

I'm glad to help providing more information. But my configuration files are messed up and ... I need some time to clean up.
