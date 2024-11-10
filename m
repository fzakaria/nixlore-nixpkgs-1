From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: Tries to stop transient mount units
Date: Sun, 10 Nov 2024 00:43:12 +0000
Message-ID: <343975.c2466527389@nixpkgs.nixlore.dev>
In-Reply-To: <343975@nixpkgs.nixlore.dev>
References: <343975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343975#issuecomment-2466527389
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some investigation, I'm fairly sure that the cause of the test failure that prompted this issue was not a difference in the actual *behavior* of stc-ng, but just a difference in the exit code. With stc-ng, it's receiving the dbus signal from systemd that the stop job failed and reporting that with an exit code. stc-perl doesn't notice the failure, because it just iterates over active units at the end looking for failures. But in the case of these mount units failing to stop, they remain mounted and therefore active. So the failed stop happens both ways, but stc-ng gets the fail signal, and stc-perl doesn't even notice. Now, stc-ng still determines its exit code at the end, after all operations are completed. So the *behavior* of the two is still the same. The only difference is the exit code is more correctly indicative of a failure with stc-ng

If we *really* want perfect bug-for-bug compatibility with stc-perl, then we can add code to the `finished_jobs` processing that checks if a failed unit is still failing and otherwise ignores it with a warning, and add a comment saying "This is bad behavior and we should remove it post 24.11 when we aren't striving for perfect bug-for-bug compatibility". But frankly, I think the difference between stc-ng and stc-perl here is negligible, and I think the way stc-ng does it is better. So I'm tempted to say we leave it.

Now, that doesn't mean we should close this issue. The fact that both stc-ng and stc-perl try to stop the transient mount unit is itself arguably a bug. I'm just saying the difference between stc-ng and stc-perl in this case doesn't seem to matter.
