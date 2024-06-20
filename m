From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cc-wrapper: add support for `hardbackedgecfi` hardening flag on x86_64 & aarch64
Date: Thu, 20 Jun 2024 08:17:46 +0000
Message-ID: <320597.c2180092818@nixpkgs.nixlore.dev>
In-Reply-To: <320597@nixpkgs.nixlore.dev>
References: <320597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320597#issuecomment-2180092818
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:sweat_smile: What on earth
```
[441571.930599] ------------[ cut here ]------------                                                                                                                                                                         
[441571.930605] WARNING: CPU: 34 PID: 4144666 at ssp_get+0x77/0x90                                                                                                                                                           
[441571.930612] Modules linked in: tcp_diag inet_diag nhpoly1305_avx2 nhpoly1305_sse2 nhpoly1305 chacha_generic chacha_x86_64 libchacha adiantum libpoly1305 camellia_generic camellia_aesni_avx2 camellia_aesni_avx_x86_64 c
amellia_x86_64 cast5_avx_x86_64 cast5_generic cast_common des_generic des3_ede_x86_64 libdes blowfish_generic blowfish_x86_64 blowfish_common serpent_avx2 serpent_avx_x86_64 serpent_sse2_x86_64 serpent_generic xts twofish
_generic twofish_avx_x86_64 twofish_x86_64_3way twofish_x86_64 twofish_common lrw algif_skcipher af_alg snd_seq_dummy snd_hrtimer snd_seq vhost_net vhost vhost_iotlb xt_CHECKSUM ipt_REJECT nf_reject_ipv4 veth af_packet cf
g80211 rfkill msr 8021q dm_crypt nft_chain_nat xt_MASQUERADE xt_mark xt_conntrack xt_pkttype xt_LOG nf_log_syslog xt_tcpudp nft_compat cbc encrypted_keys trusted asn1_encoder tee tpm nf_tables sch_fq_codel uinput ipmi_ssi
f nvidia_drm(PO) nvidia_modeset(PO) nvidia_uvm(PO) snd_hda_codec_hdmi amd64_edac edac_mce_amd snd_hda_intel edac_core snd_usb_audio intel_rapl_msr                                                                           
[441571.930703]  snd_intel_dspcfg snd_intel_sdw_acpi intel_rapl_common uvcvideo crc32_pclmul snd_hda_codec polyval_clmulni polyval_generic snd_usbmidi_lib gf128mul videobuf2_vmalloc ghash_clmulni_intel snd_ump uvc sha512_
ssse3 snd_hda_core snd_rawmidi videobuf2_memops sha256_ssse3 snd_hwdep videobuf2_v4l2 snd_seq_device sha1_ssse3 snd_pcm videodev aesni_intel bnxt_en acpi_ipmi crypto_simd sp5100_tco snd_timer cryptd videobuf2_common watch
dog rndis_host video dax_hmem ipmi_si ast cdc_ether snd cxl_acpi mc usbnet ptp ipmi_devintf mousedev input_leds wmi evdev cxl_core rapl led_class mii corsair_psu i2c_algo_bit pps_core soundcore backlight i2c_piix4 ipmi_ms
ghandler k10temp joydev mac_hid nvidia(PO) nf_nat_ftp nf_conntrack_ftp nf_nat nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 libcrc32c crc32c_generic atkbd libps2 serio vivaldi_fmap loop bonding tls tun tap macvlan bridge stp
 llc kvm_amd ccp rng_core kvm irqbypass fuse configfs efi_pstore nfnetlink efivarfs dmi_sysfs ip_tables x_tables autofs4 sr_mod cdrom hid_generic usbhid                                                                     
[441571.930819]  hid usb_storage sd_mod crc32c_intel ahci libahci xhci_pci libata xhci_pci_renesas nvme firmware_class nvme_core xhci_hcd scsi_mod nvme_auth t10_pi crc64_rocksoft crc64 crc_t10dif crct10dif_generic crct10d
if_pclmul crct10dif_common scsi_common rtc_cmos dm_mod dax nls_iso8859_1 nls_cp437 vfat fat zfs(PO) spl(O)                                                                                                                   
[441571.930855] CPU: 34 PID: 4144666 Comm: lt-run-tests Tainted: P        W  O       6.8.11-xanmod1 #1-NixOS                                                                                                                 
[441571.930858] Hardware name: Supermicro Super Server/H13SSL-NT, BIOS 1.6b 03/08/2024                                                                                                                                       
[441571.930860] RIP: 0010:ssp_get+0x77/0x90                                                                                                                                                                                  
[441571.930863] Code: 00 00 48 85 c0 74 22 48 8d 70 08 ba 08 00 00 00 48 89 e7 e8 ab f8 ff ff 48 83 c4 10 5b e9 3c 94 eb 00 e8 ec ed ff ff eb c4 90 <0f> 0b 90 b8 ed ff ff ff eb e4 66 66 2e 0f 1f 84 00 00 00 00 00 0f
[441571.930866] RSP: 0018:ff6fbe9d576939f8 EFLAGS: 00010246                                                                                                                                                                  
[441571.930869] RAX: 0000000000000000 RBX: ff368549957bb000 RCX: 0000000000000008                                                                                                                                            
[441571.930871] RDX: ff36854611ce5148 RSI: 000000000000000b RDI: ff368549957bbe40                                                                                                                                            
[441571.930873] RBP: ff6fbe9d57693a50 R08: ff368549957bb000 R09: ffffffffa744ac60                                                                                                                                            
[441571.930875] R10: ff6fbe9d57693a18 R11: ff368524e893c70c R12: ffffffffa89acae0                                                                                                                                            
[441571.930876] R13: ff36854611ce5148 R14: ff6fbe9d57693ad8 R15: ff36854611ce5148                                                                                                                                            
[441571.930878] FS:  00007ffff7d77080(0000) GS:ff36854bf7c00000(0000) knlGS:0000000000000000              
[441571.930881] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033                                          
[441571.930883] CR2: 0000000001456000 CR3: 0000002a0fbcc004 CR4: 0000000000f71ef0     
[441571.930885] PKRU: 55555554             
[441571.930886] Call Trace:                                                                                                                                                                                                  
[441571.930890]  <TASK>                                                                                       
[441571.930891]  ? ssp_get+0x77/0x90                                                                          
[441571.930894]  ? __warn+0x81/0x130                                                                          
[441571.930904]  ? ssp_get+0x77/0x90                                                                          
[441571.930907]  ? report_bug+0x125/0x160                                                                     
[441571.930914]  ? handle_bug+0x3d/0x80                                                                       
[441571.930918]  ? exc_invalid_op+0x17/0x70                                                                   
[441571.930921]  ? asm_exc_invalid_op+0x1a/0x20                                                               
[441571.930928]  ? __pfx_ssp_get+0x10/0x10                                                                    
[441571.930935]  ? ssp_get+0x77/0x90
[441571.930938]  ? ssp_get+0x4f/0x90
[441571.930941]  __regset_get+0xad/0xf0
[441571.930948]  elf_core_dump+0x583/0x1070
[441571.930953]  ? srso_alias_return_thunk+0x5/0xfbef5
[441571.930957]  ? finish_task_switch.isra.0+0x94/0x2f0
[441571.930963]  ? srso_alias_return_thunk+0x5/0xfbef5
[441571.930966]  ? mod_memcg_lruvec_state+0x15/0x30
[441571.930971]  ? srso_alias_return_thunk+0x5/0xfbef5
[441571.930974]  ? mod_objcg_state+0x245/0x2c0 
[441571.930987]  do_coredump+0x1278/0x1740
[441571.931000]  get_signal+0x91c/0xa30
[441571.931005]  ? srso_alias_return_thunk+0x5/0xfbef5
[441571.931010]  arch_do_signal_or_restart+0x3e/0x270
[441571.931017]  syscall_exit_to_user_mode+0x1da/0x240
[441571.931022]  do_syscall_64+0xce/0x210             
[441571.931026]  entry_SYSCALL_64_after_hwframe+0x79/0x81
[441571.931030] RIP: 0033:0x7ffff7e0db5c  
[441571.931076] Code: ff ff 0f 46 da e9 74 ff ff ff 0f 1f 40 00 b8 ba 00 00 00 0f 05 89 c3 e8 02 20 05 00 44 89 ea 89 de 89 c7 b8 ea 00 00 00 0f 05 <89> c3 f7 db 3d 00 f0 ff ff b8 00 00 00 00 0f 47 c3 e9 66 ff ff ff
[441571.931078] RSP: 002b:00007fffffff8970 EFLAGS: 00000246 ORIG_RAX: 00000000000000ea
[441571.931082] RAX: 0000000000000000 RBX: 00000000000017ff RCX: 00007ffff7e0db5c
[441571.931084] RDX: 0000000000000006 RSI: 00000000000017ff RDI: 00000000000017ff
[441571.931085] RBP: 00007ffff7f6fb50 R08: 0000000000000000 R09: 0000000000000000
[441571.931087] R10: 0000000000000008 R11: 0000000000000246 R12: 00007ffff7d77080
[441571.931089] R13: 0000000000000006 R14: 0000000000000000 R15: 00007fffffff97f0
[441571.931095]  </TASK>
[441571.931096] ---[ end trace 0000000000000000 ]---
```
