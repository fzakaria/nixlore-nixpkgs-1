From: "Mattisba" <Mattisba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: softmaker-office-nx (and maybe softmaker-office): enableing german spell checking and it's duden feature freezes textmaker
Date: Sun, 16 Nov 2025 12:46:51 +0000
Message-ID: <404372.c3538716567@nixpkgs.nixlore.dev>
In-Reply-To: <404372@nixpkgs.nixlore.dev>
References: <404372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404372#issuecomment-3538716567
X-GitHub-Login: Mattisba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there,

This issue still affects me. Same bug as described above when using the Duden Korrektor.
Since I have 0 clue how to actually debug, I used an LLM to troubleshoot, and it seems to think this is important (I hope it's not useless nonsense, but I thought I'd do all I can to help):
"Debugging details

I reproduced the freeze under gdb and captured a backtrace from the hung process.

Main thread (Thread 1) backtrace:

#0  0x00007ffff709450e in __futex_abstimed_wait_common ()
   from /nix/store/i3ibgfskl99qd8rslafbpaa1dmxdzh1z-glibc-2.40-66/lib/libc.so.6
#1  0x00007ffff7096e68 in pthread_cond_wait@@GLIBC_2.3.2 ()
   from /nix/store/i3ibgfskl99qd8rslafbpaa1dmxdzh1z-glibc-2.40-66/lib/libc.so.6
#2  0x00007ffff5802bcd in cond_wait (mtx=0x7ffff5a0d120 <_rt_pool>,
   condvar=0x7ffff5a0d148 <_rt_pool+40>)
   at /home/sdbuild/jenkins/workspace/Dpf-Main/Components/konrad/src/SGAnalyseSP/src/inc/MTXWrapper.h:343
#3  _SGARTPool_GetFreeRuntime (dispatch=0x7fffffff9298, which=0x7fffffff92a0)
   at /home/sdbuild/jenkins/workspace/Dpf-Main/Components/konrad/src/SGAnalyseSP/src/SGARunTimePool.c:859
#4  0x00007ffff5803420 in SGAnalyse_AllocateHandle (handle=0x7fffffff9300)
   at /home/sdbuild/jenkins/workspace/Dpf-Main/Components/konrad/src/SGAnalyseSP/src/SGAHandle.c:408
#5  0x00007ffff74d855d in DoFullAnalysis (dpfHandle=0x319d670,
   tmpSentence=0x4271d30 "Aa", bset=0x7fffffff9450, msgPtr=0x7fffffff9440,
   sentenceStart=0, fastCompleteSentence=0)
   at /home/sdbuild/jenkins/workspace/Dpf-Main/src/dpfKd/dpfKd.c:1563
#6  0x00007ffff74da6d5 in Dpf_StartAnalyse (...)
   at /home/sdbuild/jenkins/workspace/Dpf-Main/src/dpfKd/dpfKd.c:1795
#7  Dpf_KdCheckInternal (...)
   at /home/sdbuild/jenkins/workspace/Dpf-Main/src/dpfKd/dpfKd.c:2214
#8  0x00007ffff7424091 in locCheck (...)
   at /home/sdbuild/jenkins/workspace/Dpf-Main/src/DpfLib/dpfLocal.c:1501
#9  0x0000000001376769 in ?? ()
#10 0x00000000013796b7 in ?? ()
#11 0x000000000136e261 in ?? ()
...
#29 0x00007ffff702a47e in __libc_start_call_main ()
   from /nix/store/i3ibgfskl99qd8rslafbpaa1dmxdzh1z-glibc-2.40-66/lib/libc.so.6

Other threads were idle or polling; nothing else appeared to be progressing. The main thread is blocked in _SGARTPool_GetFreeRuntime, waiting on a condition variable in the _rt_pool structure, which suggests a deadlock or a stuck worker in the Duden/SGAnalyse runtime pool."
