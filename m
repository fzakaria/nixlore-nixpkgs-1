From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput-gestures: 2.76 -> 2.77
Date: Fri, 25 Oct 2024 02:16:59 +0000
Message-ID: <346289.c2436673359@nixpkgs.nixlore.dev>
In-Reply-To: <346289@nixpkgs.nixlore.dev>
References: <346289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346289#issuecomment-2436673359
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That unfortunately wasn't it. 

You should run `git rebase -i HEAD~2` locally, this will prompt you to make changes to 2 recent commits.
In the edit window, change the last commit's pick to squash and save. This means that your last commit will be merged to its parent commit.

This will open another edit window prompting you to edit the final commit message which you can change as you like. As I asked, keep `libinput-gestures: 2.76 -> 2.77` as the commit name and remove the rest.

This above process recreates the commits and old commits are not available at all (changes are still present don't worry, if done correctly). And so the new commits need to be force pushed. 

```
git force --push-with-lease
```
