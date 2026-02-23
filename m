From: "btlogy" <btlogy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jitsi Breakout rooms missing
Date: Mon, 23 Feb 2026 19:02:50 +0000
Message-ID: <330169.c3946716159@nixpkgs.nixlore.dev>
In-Reply-To: <330169@nixpkgs.nixlore.dev>
References: <330169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330169#issuecomment-3946716159
X-GitHub-Login: btlogy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hmm, I have this config: https://github.com/Lassulus/superconfig/blob/master/2configs/services/coms/jitsi.nix and it works for me.
>
> If I'm mod in a room I get this button on the participant list:
> https://private-user-images.githubusercontent.com/621759/549351486-b391a69f-4f33-4f78-bda0-b69b620cf6d8.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NzE4NzMwMjQsIm5iZiI6MTc3MTg3MjcyNCwicGF0aCI6Ii82MjE3NTkvNTQ5MzUxNDg2LWIzOTFhNjlmLTRmMzMtNGY3OC1iZGEwLWI2OWI2MjBjZjZkOC5wbmc_WC1BbXotQWxnb3JpdGhtPUFXUzQtSE1BQy1TSEEyNTYmWC1BbXotQ3JlZGVudGlhbD1BS0lBVkNPRFlMU0E1M1BRSzRaQSUyRjIwMjYwMjIzJTJGdXMtZWFzdC0xJTJGczMlMkZhd3M0X3JlcXVlc3QmWC1BbXotRGF0ZT0yMDI2MDIyM1QxODUyMDRaJlgtQW16LUV4cGlyZXM9MzAwJlgtQW16LVNpZ25hdHVyZT1mNWMyMmRhNmM3ZThhMjI1NTcwYzI0NTYxOTg3ODUyMTRjMDMyY2NhOTU2NTk1MTQ2ODkwNjQ4Y2FhMzhjNDE5JlgtQW16LVNpZ25lZEhlYWRlcnM9aG9zdCJ9.zDX-2SJmZJx1iENdrGeiGwGM_dvaqyZ-yiJ-wuAHzAU

Thank you for sharing your configuration @Lassulus: it has helped.

I've made a few attempts to match your configuration and got the breakout room button showing up when I've removed `secureDomain.enable = true;` from mine. Not w/o manually restarting the `prosody.service` though.
What bothers me now is that I could just re-enabled the `secureDomain` and still have the breakout room button!

Just to be sure, I've reset my configuration to its original version and I still see the breakout room button (not before an other manual restart of `prosody.service`)...

I wish I have a much deterministic solution, but I suspect the issue has something to do w/ the state of prosody...
I'll rollout a fresh instance in a few days and see if this issue popup again (I bet it will not).
