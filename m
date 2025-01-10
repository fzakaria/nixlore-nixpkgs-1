From: "M1N0RM1N3R" <M1N0RM1N3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [osu-lazer-bin] File picker can't access any files or home directories
Date: Fri, 10 Jan 2025 06:14:53 +0000
Message-ID: <372467.c2581858733@nixpkgs.nixlore.dev>
In-Reply-To: <372467@nixpkgs.nixlore.dev>
References: <372467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372467#issuecomment-2581858733
X-GitHub-Login: M1N0RM1N3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fufexan 
> Sounds like a permission issue to me. I've tested this (with my flake) and it seems to work for mp3s but not flacs. ![image](https://private-user-images.githubusercontent.com/36706276/401700518-40242721-b8f7-4e14-97b1-17c917935ce8.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MzY0ODgzNDIsIm5iZiI6MTczNjQ4ODA0MiwicGF0aCI6Ii8zNjcwNjI3Ni80MDE3MDA1MTgtNDAyNDI3MjEtYjhmNy00ZTE0LTk3YjEtMTdjOTE3OTM1Y2U4LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTAxMTAlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwMTEwVDA1NDcyMlomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWQ0ZTUzMjM4ZWNiNWFhNGM1OGQ0ZDgwZGZhZGZmZGNkNGJlZjEzZDAzNGI2ZmQyZjEzMzM1NzljN2I0NWM2MzgmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.nGQy74gSqHn1AcU9tk1GDdiks2T9yxmHKpj3eGta9Ws)
> 
> EDIT: The fact that most folders show up empty is because you're selecting folders with no mp3s inside.

I tried running as sudo. I could get into my home directory, but even folders that I know have audio files in them stiill show up empty.

Edit to add: Turns out I had some bugged filenames in my ~/Music folder. When mounting my backup from my previous system in Pika Backup / Vorta and just copying the main folders over with Dolphin, it created the folder structure OK, but gave up as soon as it ran into a file it couldn't copy. I tried copying individual subdirectories from backup, and it worked...

@gepbird 
> If you still have this issue unsolved, can you share your log files? They are at `~/.local/share/osu/logs`

## From the root run (to render permissions irrelevant, but breaks libbass)
[1736488290.auth.log](https://github.com/user-attachments/files/18371271/1736488290.auth.log)
[1736488290.database.log](https://github.com/user-attachments/files/18371272/1736488290.database.log)
[1736488290.input.log](https://github.com/user-attachments/files/18371273/1736488290.input.log)
[1736488290.network.log](https://github.com/user-attachments/files/18371274/1736488290.network.log)
[1736488290.performance.log](https://github.com/user-attachments/files/18371275/1736488290.performance.log)
[1736488290.runtime.log](https://github.com/user-attachments/files/18371276/1736488290.runtime.log)

## From a clean install (`~/.local/share $ mv osu osu.bak`) as myself from home-manager after a reboot (reverting the `sudo nixos-rebuild test` equivalent)
[1736489182.auth.log](https://github.com/user-attachments/files/18371379/1736489182.auth.log)
[1736489182.database.log](https://github.com/user-attachments/files/18371380/1736489182.database.log)
[1736489182.input.log](https://github.com/user-attachments/files/18371381/1736489182.input.log)
[1736489182.network.log](https://github.com/user-attachments/files/18371382/1736489182.network.log)
[1736489182.performance.log](https://github.com/user-attachments/files/18371383/1736489182.performance.log)
[1736489182.runtime.log](https://github.com/user-attachments/files/18371384/1736489182.runtime.log)
Apparently it works now?

I also tried running with my main data folder, and it works too now? Huh. Maybe it just needed a reboot or something? I don't know.
