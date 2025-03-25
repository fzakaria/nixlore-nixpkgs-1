From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faust2jack: fix strictDeps build, magnetophonDSP.VoiceOfFaust: disable PIE hardening
Date: Tue, 25 Mar 2025 16:38:25 +0000
Message-ID: <370993.c2751873819@nixpkgs.nixlore.dev>
In-Reply-To: <370993@nixpkgs.nixlore.dev>
References: <370993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370993#issuecomment-2751873819
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built again, and it runs now, but the puredata element of VoiceOfFaust doesn't run.
I haven't figured out why yet.

This doesn't run:
```
./results/magnetophonDSP.VoiceOfFaust-x86_64-linux/bin/pitchTrackerGUI
Terminated
```
it's a simple script:
```
bat ./results/magnetophonDSP.VoiceOfFaust-x86_64-linux/bin/pitchTrackerGUI
  #!/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash
  # a NixOS friendly prompt

  #////////////////////////////////////////////////////////
  # startup script for the pitchtracker
  #////////////////////////////////////////////////////////
  # If this script is killed, kill everything.
  trap "kill -- -$$" EXIT

  pd -nodac -nomidi -jack ../PureData/OscSendVoc.pd &
```
when I run the main command manually, it does run:  
```
pd -nodac -nomidi -jack ../PureData/OscSendVoc.pd &
[1] 2749413
```
