From: "bvngee" <bvngee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden-desktop: Biometric login not supported
Date: Mon, 11 May 2026 22:15:10 +0000
Message-ID: <371479.c4425603198@nixpkgs.nixlore.dev>
In-Reply-To: <371479@nixpkgs.nixlore.dev>
References: <371479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371479#issuecomment-4425603198
X-GitHub-Login: bvngee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Biometric unlock is currently working for me. However, two things to keep in mind:
- Due to https://github.com/nix-community/home-manager/issues/5559, if you've installed bitwarden via home-manager then it will not work. For the bitwarden-desktop polkit policy file to be correctly installed, installed it via `environment.systemPackages`.
- `~/.mozilla` must already exist before opening bitwarden-desktop, so that bitwarden-desktop can pass it's check to automatically install the native-messaging-hosts file. See code bitwarden code [here](https://github.com/bitwarden/clients/blob/c6169432bb1c157a6ca67ed3c8d40406c0d4bc73/apps/desktop/src/main/native-messaging.main.ts#L183-L210) (it's still the same in main but a little less clear).

Also note that according to Quexten's comment [here](https://www.reddit.com/r/Bitwarden/comments/1h4bjd5/comment/lzxrumn/?utm_source=share&utm_medium=web3x&utm_name=web3xcss&utm_term=1&utm_content=share_button), biometric unlock only works after bitwarden-desktop has been unlocked manually with the master-password at least once, i.e. on startup. After that, biometric unlock works perfectly.

https://github.com/user-attachments/assets/c5e91b3d-8667-4e4d-9773-7eb7ec0c3ac3

https://github.com/user-attachments/assets/2ef2ad7e-4acd-4193-9abc-445fc441b8af
