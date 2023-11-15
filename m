From: "mdblack98" <mdblack98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtx: unvendor hamlib
Date: Wed, 15 Nov 2023 05:49:35 +0000
Message-ID: <266355.c1811848214@nixpkgs.nixlore.dev>
In-Reply-To: <266355@nixpkgs.nixlore.dev>
References: <266355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266355#issuecomment-1811848214
X-GitHub-Login: mdblack98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The FT818 is known to be slow...how does it behave  if you connect WSJT-X directly to the rig instead of FLRig?  It might be a bit faster.  I see a 150ms delay on several commands in FLRig for the FT818.I can see one bug in Hamlib that is causing a 540ms delay that I've fixed now.But it looks like what  we need to do is have the FT818 use cached information all the time.Le

Here's the timing
PTT is requested[2023-11-14 23:41:16.777208][00:01:00.071254][RIGCTRL:trace] #: Transceiver::TransceiverState(online: yes Frequency {144174000Hz, 144175000Hz} Mode: DIG_U; SPLIT: on; PTT: on)
Get active VFO started[2023-11-14 23:41:16.777233][00:01:00.071279][RIGCTRL:debug] 2:rig.c(3193):rig_get_vfo entered
Get active VFO ended[2023-11-14 23:41:16.779085][00:01:00.073132][RIGCTRL:debug] 2:rig_get_vfo: elapsed=2ms
Set VFOB freq[2023-11-14 23:41:16.779133][00:01:00.073180][RIGCTRL:trace] rig_set_split_freq_mode freq=144175000 mode = PKTUSB
    [2023-11-14 23:41:17.469664][00:01:00.763711][RIGCTRL:debug] 4:flrig_transaction: elapsed=690ms
    Get VFOB mode    [2023-11-14 23:41:17.469742][00:01:00.763788][RIGCTRL:debug] 4:flrig.c(1653):flrig_get_mode entered
    [2023-11-14 23:41:18.124848][00:01:01.418894][RIGCTRL:debug] 5:flrig_transaction: elapsed=655ms
    Set VFOB mode (should not need to do this -- it's a bug)    [2023-11-14 23:41:18.125083][00:01:01.419130][RIGCTRL:trace] flrig_get_mode: mode= width='DIG'
    [2023-11-14 23:41:18.667228][00:01:01.961274][RIGCTRL:debug] 5:flrig_transaction: elapsed=541ms
    Set VFOA active    [2023-11-14 23:41:18.667332][00:01:01.961404][RIGCTRL:trace] flrig_set_vfo: vfo=VFOA
    [2023-11-14 23:41:18.946755][00:01:02.240801][RIGCTRL:debug] 6:flrig_transaction: elapsed=279ms
[2023-11-14 23:41:18.951298][00:01:02.245344][RIGCTRL:debug] 2:rig_set_split_freq_mode: elapsed=2172ms

Now we get to PTT which is done quickly....[2023-11-14 23:41:18.951491][00:01:02.245537][RIGCTRL:debug] flrig_set_ptt: fast_set_ptt=0[2023-11-14 23:41:18.958349][00:01:02.252395][RIGCTRL:debug] 2:rig_set_ptt: elapsed=7ms


Message ID: ***@***.***>
