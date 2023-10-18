From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME's Search Result for Settings app is broken
Date: Wed, 18 Oct 2023 03:15:15 +0000
Message-ID: <261679.c1767556145@nixpkgs.nixlore.dev>
In-Reply-To: <261679@nixpkgs.nixlore.dev>
References: <261679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261679#issuecomment-1767556145
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like none of the entries in the "Setting" search result are working.

I am not sure if this fixed it, but I tried reordering the duplicated setting list, making sure to drag on entry before the other, and it was working for some time. But I am not able to replicate it - post probably, it was because the Settings app was already opened?

#253928 probably forgot to document the rest of the entries.

This is what I was able to find from `journalctl`:
```
Oct 18 08:33:43 lenovo-s540 .gnome-control-[3354]: GstPlay: 'playbin' element not found, please check your setup
Oct 18 08:33:43 lenovo-s540 systemd-coredump[3383]: Process 3354 (.gnome-control-) of user 1000 dumped core.
                                                    #20 0x00000000004d0680 cc_split_row_set_default_illustration_resource (.gnome-control-center-wrapped + 0xd0680)
                                                    #21 0x00000000004a1a04 setup_illustrations (.gnome-control-center-wrapped + 0xa1a04)
                                                    #26 0x000000000045e89c cc_panel_loader_load_by_name (.gnome-control-center-wrapped + 0x5e89c)
                                                    #27 0x0000000000462c0a set_active_panel_from_id.constprop.0 (.gnome-control-center-wrapped + 0x62c0a)
                                                    #32 0x0000000000460d56 row_activated_cb (.gnome-control-center-wrapped + 0x60d56)
                                                    #40 0x000000000046137a cc_panel_list_set_active_panel (.gnome-control-center-wrapped + 0x6137a)
                                                    #41 0x00000000004626c4 cc_window_constructed (.gnome-control-center-wrapped + 0x626c4)
                                                    #45 0x000000000046321e cc_window_new (.gnome-control-center-wrapped + 0x6321e)
                                                    #46 0x000000000045c604 cc_application_startup (.gnome-control-center-wrapped + 0x5c604)
                                                    #53 0x000000000045bcab main (.gnome-control-center-wrapped + 0x5bcab)
                                                    #56 0x000000000045bf65 _start (.gnome-control-center-wrapped + 0x5bf65)
```
