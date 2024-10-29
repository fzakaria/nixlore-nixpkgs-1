From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wxedid: init at 0.0.33
Date: Tue, 29 Oct 2024 10:44:59 +0000
Message-ID: <345711.c2443865817@nixpkgs.nixlore.dev>
In-Reply-To: <345711@nixpkgs.nixlore.dev>
References: <345711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345711#issuecomment-2443865817
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that you mention it, both your approach and using `wrapGAppsHook3` causes a SIGSEGV on my system.

```
                Stack trace of thread 433326:
                #0  0x0000000000425d5c n/a (.wxedid-wrapped + 0x25d5c)
                #1  0x0000000000425e71 n/a (.wxedid-wrapped + 0x25e71)
                #2  0x00007a0569e29d62 _ZN12wxEvtHandler23ProcessEventIfMatchesIdERK21wxEventTableEntryBasePS_R7wxEvent (libwx_baseu-3.2.so.0 + 0x229d62)
                #3  0x00007a0569e29f3b _ZN16wxEventHashTable11HandleEventER7wxEventP12wxEvtHandler (libwx_baseu-3.2.so.0 + 0x229f3b)
                #4  0x00007a0569e2a5a9 _ZN12wxEvtHandler11TryHereOnlyER7wxEvent (libwx_baseu-3.2.so.0 + 0x22a5a9)
                #5  0x00007a0569e2a033 _ZN12wxEvtHandler10DoTryChainER7wxEvent (libwx_baseu-3.2.so.0 + 0x22a033)
                #6  0x00007a0569e2a739 _ZN12wxEvtHandler12ProcessEventER7wxEvent (libwx_baseu-3.2.so.0 + 0x22a739)
                #7  0x00007a056a5a53fb _ZN12wxWindowBase8TryAfterER7wxEvent (libwx_gtk3u_core-3.2.so.0 + 0x5a53fb)
                #8  0x00007a056a5a53fb _ZN12wxWindowBase8TryAfterER7wxEvent (libwx_gtk3u_core-3.2.so.0 + 0x5a53fb)
                #9  0x00007a056a5a53fb _ZN12wxWindowBase8TryAfterER7wxEvent (libwx_gtk3u_core-3.2.so.0 + 0x5a53fb)
                #10 0x00007a056a611822 _ZN24wxScrollHelperEvtHandler12ProcessEventER7wxEvent (libwx_gtk3u_core-3.2.so.0 + 0x611822)
                #11 0x00007a056a650fa9 _ZN6wxGrid11DoSendEventER11wxGridEvent (libwx_gtk3u_core-3.2.so.0 + 0x650fa9)
                #12 0x00007a056a651487 _ZN6wxGrid9SendEventEiiiRK8wxString (libwx_gtk3u_core-3.2.so.0 + 0x651487)
                #13 0x00007a056a65fe25 _ZN6wxGrid14SetCurrentCellERK16wxGridCellCoords (libwx_gtk3u_core-3.2.so.0 + 0x65fe25)
                #14 0x00007a056a660005 _ZN6wxGrid24UpdateCurrentCellOnRedimEv (libwx_gtk3u_core-3.2.so.0 + 0x660005)
                #15 0x00007a056a660238 _ZN6wxGrid8SetTableEP15wxGridTableBasebNS_20wxGridSelectionModesE (libwx_gtk3u_core-3.2.so.0 + 0x660238)
                #16 0x00000000004271be n/a (.wxedid-wrapped + 0x271be)
                #17 0x000000000041dd76 n/a (.wxedid-wrapped + 0x1dd76)
                #18 0x000000000041e263 n/a (.wxedid-wrapped + 0x1e263)
                #19 0x00007a0569d353f2 _Z7wxEntryRiPPw (libwx_baseu-3.2.so.0 + 0x1353f2)
                #20 0x000000000041d2c5 n/a (.wxedid-wrapped + 0x1d2c5)
                #21 0x00007a056963127e __libc_start_call_main (libc.so.6 + 0x2a27e)
                #22 0x00007a0569631339 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a339)
                #23 0x000000000041d1a5 n/a (.wxedid-wrapped + 0x1d1a5)
```
