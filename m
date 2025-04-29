From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: neovim-unwrapped
Date: Tue, 29 Apr 2025 13:28:53 +0000
Message-ID: <402822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402822
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

_No response_

### Introduction

Building **neovim-unwrapped** multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps to reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A neovim-unwrapped && nix-build '<nixpkgs>' -A neovim-unwrapped --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#neovim-unwrapped && nix build nixpkgs#neovim-unwrapped --rebuild --keep-failed
```
### 2. Compare the build artifacts

If the previous command completes successfully, no differences were found and
there's nothing to do, builds are reproducible.
If it terminates with the error message `error: derivation '<X>' may not be
deterministic: output '<Y>' differs from '<Z>'`, use `diffoscope` to investigate
the discrepancies between the two build outputs. You may need to add the
`--exclude-directory-metadata recursive` option to ignore files and directories
metadata (*e.g. timestamp*) differences.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
```
### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A neovim-unwrapped)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#neovim-unwrapped)
```
### Diffoscope log
```console
--- /nix/store/sn57wwslyh4vq27xwb0h0cza25b90in3-neovim-unwrapped-0.11.1.check
+++ /dev/shm/nix/store/sn57wwslyh4vq27xwb0h0cza25b90in3-neovim-unwrapped-0.11.1.check
│   --- /nix/store/sn57wwslyh4vq27xwb0h0cza25b90in3-neovim-unwrapped-0.11.1.check/bin
├── +++ /dev/shm/nix/store/sn57wwslyh4vq27xwb0h0cza25b90in3-neovim-unwrapped-0.11.1.check/bin
│ │   --- /nix/store/sn57wwslyh4vq27xwb0h0cza25b90in3-neovim-unwrapped-0.11.1.check/bin/nvim
│ ├── +++ /dev/shm/nix/store/sn57wwslyh4vq27xwb0h0cza25b90in3-neovim-unwrapped-0.11.1.check/bin/nvim
│ │┄ File has been modified after NT_GNU_BUILD_ID has been applied.
│ │ ├── readelf --wide --notes {}
│ │ │ @@ -1,12 +1,12 @@
│ │ │
│ │ │  Displaying notes found in: .note.gnu.property
│ │ │    Owner                Data size         Description
│ │ │    GNU                  0x00000030        NT_GNU_PROPERTY_TYPE_0        Properties: x86 ISA needed: x86-64-baseline, x86 feature used: x86, XMM, x86 ISA used: x86-64-baseline
│ │ │
│ │ │  Displaying notes found in: .note.gnu.build-id
│ │ │    Owner                Data size         Description
│ │ │ +  GNU                  0x00000014        NT_GNU_BUILD_ID (unique build ID bitstring)         Build ID: d94c0ce02cb9e595cffab1dcaab75b9d0ec8a7f5
│ │ │ -  GNU                  0x00000014        NT_GNU_BUILD_ID (unique build ID bitstring)         Build ID: 202e64e804804b3a18429aa6e45c8bcfcb774b0d
│ │ │
│ │ │  Displaying notes found in: .note.ABI-tag
│ │ │    Owner                Data size         Description
│ │ │    GNU                  0x00000010        NT_GNU_ABI_TAG (ABI version tag)            OS: Linux, ABI: 3.10.0
│ │ ├── strings --all --bytes=8 {}
│ │ │┄ Ordering differences only
│ │ │ @@ -11929,19 +11929,19 @@
│ │ │  matchpairs
│ │ │  modifiable
│ │ │  paragraphs
│ │ │  foldenable
│ │ │  tagbsearch
│ │ │  laststatus
│ │ │  visualbell
│ │ │ -maxcombine
│ │ │  cursorbind
│ │ │  scrollback
│ │ │  scrollbind
│ │ │  delcombine
│ │ │ +maxcombine
│ │ │  backupcopy
│ │ │  lazyredraw
│ │ │  autoindent
│ │ │  showcmdloc
│ │ │  keywordprg
│ │ │  copyindent
│ │ │  errorbells
│ │ │ @@ -11988,16 +11988,16 @@
...
│ │ │  parameters
│ │ │ +replace_last
│ │ │  msg_show
│ │ │  parameters
│ │ │ -replace_last
│ │ │  msg_clear
│ │ │  parameters
│ │ │  msg_showcmd
│ │ │  parameters
│ │ │  msg_showmode
│ │ │  parameters
│ │ │  msg_ruler
│ │ │  parameters
│ │ │  msg_history_show
│ │ │  parameters
│ │ │  msg_history_clear
│ │ │  parameters
│ │ │  error_exit
│ │ │ -parameters
│ │ │  ui_options
│ │ │  ext_cmdline
│ │ │  ext_popupmenu
│ │ │  ext_tabline
│ │ │  ext_wildmenu
│ │ │  ext_messages
│ │ │  ext_linegrid
│ │ ├── objdump --line-numbers --disassemble --demangle --reloc --no-show-raw-insn --section=.text {}
│ │ │ @@ -29887,15 +29887,15 @@
│ │ │   mov    %rdx,(%rsp)
│ │ │   mov    %rbx,%rsi
│ │ │   call   698b40 <strequal>
│ │ │   mov    (%rsp),%rdx
│ │ │   test   %al,%al
│ │ │   jne    4757be <nvim_buf_set_extmark+0xa5e>
│ │ │   mov    %rbx,%rsi
│ │ │ + lea    0x43ad1a(%rip),%rdi
│ │ │ - lea    0x43ad25(%rip),%rdi
│ │ │   mov    %rdx,(%rsp)
│ │ │   call   698b40 <strequal>
│ │ │   mov    (%rsp),%rdx
│ │ │   test   %al,%al
│ │ │   je     475ef4 <nvim_buf_set_extmark+0x1194>
│ │ │   movb   $0x2,0xd1(%rsp)
│ │ │   movzbl 0xc1(%r15),%r14d
│ │ │ @@ -575154,15 +575154,15 @@
│ │ │   mov    $0x5,%edx
│ │ │   lea    0x24326a(%rip),%rsi
│ │ │   call   458250 <dcgettext@plt>
│ │ │   mov    %rax,%rdi
│ │ │   call   6aa5e0 <msg_puts>
│ │ │   jmp    692bc3 <swapfile_info.lto_priv.0+0x413>
│ │ │   xor    %edi,%edi
│ │ │ + lea    0x21cb46(%rip),%rsi
│ │ │ - lea    0x21cb41(%rip),%rsi
│ │ │   call   458250 <dcgettext@plt>
│ │ │   mov    %rax,%rdi
│ │ │   jmp    69299f <swapfile_info.lto_priv.0+0x1ef>
│ │ │   xor    %esi,%esi
│ │ │   mov    %r15,%rdi
│ │ │   call   87fdf0 <msg_outtrans.constprop.1>
│ │ │   jmp    692960 <swapfile_info.lto_priv.0+0x1b0>
│ │ │ @@ -585136,15 +585136,15 @@
...
│ │ │ @@ -814489,15 +814489,15 @@
│ │ │   mov    %al,(%rdx)
│ │ │   movslq 0x1c0(%rsp),%rax
│ │ │   shl    $0x6,%rax
│ │ │   mov    0x1e0(%rsp),%rsi
│ │ │   cmp    %rsi,0x20(%r13,%rax,1)
│ │ │   je     7847ae <shada_pack_entry.lto_priv.0+0xb0e>
│ │ │   mov    %rbx,%rdx
│ │ │ + lea    0x12a8ab(%rip),%rdi
│ │ │ - lea    0x12a8b0(%rip),%rdi
│ │ │   mov    $0x2,%esi
│ │ │   call   6bd7b0 <mpack_str>
│ │ │   mov    0x1e0(%rsp),%rsi
│ │ │   lea    0x48(%rsp),%rdi
│ │ │   call   6bd490 <mpack_integer>
│ │ │   jmp    7847ae <shada_pack_entry.lto_priv.0+0xb0e>
│ │ │   mov    %r13b,(%rdx)
│ │ ├── readelf --wide --decompress --hex-dump=.rodata {}
│ │ │ @@ -847,58 +847,58 @@
│ │ │    0x008af4c0 745f706f 7075706d 656e755f 6974656d t_popupmenu_item
│ │ │    0x008af4d0 006e7669 6d5f5f69 6e76616c 69646174 .nvim__invalidat
│ │ │    0x008af4e0 655f676c 7970685f 63616368 65006e76 e_glyph_cache.nv
│ │ │    0x008af4f0 696d5f62 75665f63 72656174 655f7573 im_buf_create_us
│ │ │    0x008af500 65725f63 6f6d6d61 6e640070 61007662 er_command.pa.vb
│ │ │    0x008af510 00706200 65620077 63006764 00716500 .pb.eb.wc.gd.qe.
│ │ │    0x008af520 68660064 67006268 00686800 65690077 hf.dg.bh.hh.ei.w
│ │ │ +  0x008af530 69006869 00636900 736a0068 6b006b6d i.hi.ci.sj.hk.km
│ │ │ -  0x008af530 69006369 00686900 736a0068 6b006b6d i.ci.hi.sj.hk.km
│ │ │    0x008af540 00776d00 66700067 70006a73 00627400 .wm.fp.gp.js.bt.
│ │ │    0x008af550 6c770070 77007377 00777700 6c7a0061 lw.pw.sw.ww.lz.a
│ │ │    0x008af560 77610063 69610073 74610073 75610077 wa.cia.sta.sua.w
│ │ │    0x008af570 66620072 64620063 72620073 63620073 fb.rdb.crb.scb.s
│ │ │    0x008af580 77620062 6b630063 75630072 6c630066 wb.bkc.cuc.rlc.f
│ │ │    0x008af590 69630066 64630073 70630073 74630074 ic.fdc.spc.stc.t
│ │ │    0x008af5a0 67630073 6d630069 6d630069 6e630061 gc.smc.imc.inc.a
│ │ │ +  0x008af5b0 6364006d 66640073 6d640069 6d64006d cd.mfd.smd.imd.m
│ │ │ -  0x008af5b0 6364006d 66640073 6d64006d 6d640069 cd.mfd.smd.mmd.i
│ │ │    0x008af5c0 6d64006d 6c650073 78650066 6465006d md.mle.sxe.fde.m
│ │ │    0x008af5d0 65660072 75660076 69660065 6f660073 ef.ruf.vif.eof.s
│ │ │    0x008af5e0 70660075 64660073 77660073 64660074 pf.udf.swf.sdf.t
│ │ │    0x008af5f0 70660069 73660077 69670068 6c670077 pf.isf.wig.hlg.w
│ │ │    0x008af600 66680077 6d680063 64680063 77680070 fh.wmh.cdh.cwh.p
│ │ │    0x008af610 76680069 73690061 72690062 72690066 vh.isi.ari.bri.f
│ │ │    0x008af620 64690069 6d690069 736b0077 616b0062 di.imi.isk.wak.b
│ │ │    0x008af630 736b0062 726b0073 706b006c 706c0063 sk.brk.spk.lpl.c
│ │ │    0x008af640 756c0073 736c0066 636c0066 6d6c0073 ul.ssl.fcl.fml.s
│ │ │ +  0x008af650 6f6c0063 736c0067 746c0073 746c0073 ol.csl.gtl.stl.s
│ │ │ +  0x008af660 636c006c 726d0077 636d006d 736d0063 cl.lrm.wcm.msm.c
│ │ │ -  0x008af650 6f6c0073 636c0073 746c0067 746c0063 ol.scl.stl.gtl.c
│ │ │ -  0x008af660 736c006c 726d0077 636d006d 736d0063 sl.lrm.wcm.msm.c
│ │ │    0x008af670 6f6d0073 6c6d0065 666d0073 686d0077 om.slm.efm.shm.w
│ │ │    0x008af680 696d0066 646d0067 666d0074 706d0069 im.fdm.gfm.tpm.i
│ │ │    0x008af690 636d0074 746d0063 696e0066 656e0066 cm.ttm.cin.fen.f
│ │ │    0x008af6a0 646e0073 796e0067 666e006d 636f0065 dn.syn.gfn.mco.e
│ │ │    0x008af6b0 6d6f0073 706f0073 626f006a 6f70006b mo.spo.sbo.jop.k
│ │ │    0x008af6c0 6d70006c 6f700077 6f70006d 6d700064 mp.lop.wop.mmp.d
...
│ │ │ -  0x008e6400 616d65aa 6572726f 725f6578 6974aa70 ame.error_exit.p
│ │ │ -  0x008e6410 6172616d 65746572 739192a7 496e7465 arameters...Inte
│ │ │ -  0x008e6420 676572a6 73746174 7573a573 696e6365 ger.status.since
│ │ │ -  0x008e6430 0caa7569 5f6f7074 696f6e73 9aa37267 ..ui_options..rg
│ │ │    0x008e6440 62ab6578 745f636d 646c696e 65ad6578 b.ext_cmdline.ex
│ │ │    0x008e6450 745f706f 7075706d 656e75ab 6578745f t_popupmenu.ext_
│ │ │    0x008e6460 7461626c 696e65ac 6578745f 77696c64 tabline.ext_wild
│ │ │    0x008e6470 6d656e75 ac657874 5f6d6573 73616765 menu.ext_message
│ │ │    0x008e6480 73ac6578 745f6c69 6e656772 6964ad65 s.ext_linegrid.e
│ │ │    0x008e6490 78745f6d 756c7469 67726964 ab657874 xt_multigrid.ext
│ │ │    0x008e64a0 5f686c73 74617465 ae657874 5f746572 _hlstate.ext_ter
│ │ │ @@ -20103,17 +20103,17 @@
│ │ │    0x008fa840 0c736574 72676266 0c736574 72676262 .setrgbf.setrgbb
│ │ │    0x008fa850 0a717565 72791076 696d2e74 65726d63 .query.vim.termc
│ │ │    0x008fa860 61700c72 65717569 72650512 7465726d ap.require..term
│ │ │    0x008fa870 67756963 6f6c6f72 730a3234 6269740e guicolors.24bit.
│ │ │    0x008fa880 74727565 636f6c6f 72087267 620e434f truecolor.rgb.CO
│ │ │    0x008fa890 4c4f5254 45524d0b 67657465 6e76076f LORTERM.getenv.o
│ │ │    0x008fa8a0 730c1b5d 31313b3f 070a7772 6974650b s..]11;?..write.
│ │ │ +  0x008fa8b0 7374646f 75740769 6f000100 04096f6e stdout.io.....on
│ │ │ +  0x008fa8c0 6365020d 63616c6c 6261636b 000b6e65 ce..callback..ne
│ │ │ +  0x008fa8d0 73746564 020a6772 6f757000 0d56696d sted..group..Vim
│ │ │ -  0x008fa8b0 7374646f 75740769 6f000100 040b6e65 stdout.io.....ne
│ │ │ -  0x008fa8c0 73746564 020d6361 6c6c6261 636b0009 sted..callback..
│ │ │ -  0x008fa8d0 6f6e6365 020a6772 6f757000 0d56696d once..group..Vim
│ │ │    0x008fa8e0 456e7465 72000100 040b6e65 73746564 Enter.....nested
│ │ │    0x008fa8f0 02096465 73636555 70646174 65207468 ..desceUpdate th
│ │ │    0x008fa900 65207661 6c756520 6f662027 6261636b e value of 'back
│ │ │    0x008fa910 67726f75 6e642720 6175746f 6d617469 ground' automati
│ │ │    0x008fa920 63616c6c 79206261 73656420 6f6e2074 cally based on t
│ │ │    0x008fa930 68652074 65726d69 6e616c20 656d756c he terminal emul
│ │ │    0x008fa940 61746f72 27732062 61636b67 726f756e ator's backgroun
│ │ ├── readelf --wide --decompress --hex-dump=.data.rel.ro {}
│ │ │ @@ -229,77 +229,77 @@
│ │ │    0x009a16e0 1af58a00 00000000 70000000 00000000 ........p.......
│ │ │    0x009a16f0 64bb8b00 00000000 4c010000 00000000 d.......L.......
│ │ │    0x009a1700 1df58a00 00000000 da000000 00000000 ................
│ │ │    0x009a1710 fcd58a00 00000000 de000000 00000000 ................
│ │ │    0x009a1720 03b08b00 00000000 c4000000 00000000 ................
│ │ │    0x009a1730 8ce38a00 00000000 4f000000 00000000 ........O.......
│ │ │    0x009a1740 efac8b00 00000000 57000000 00000000 ........W.......
│ │ │ +  0x009a1750 c7f78a00 00000000 35000000 00000000 ........5.......
│ │ │ +  0x009a1760 20f58a00 00000000 79000000 00000000  .......y.......
│ │ │ -  0x009a1750 20f58a00 00000000 79000000 00000000  .......y.......
│ │ │ -  0x009a1760 c7f78a00 00000000 35000000 00000000 ........5.......
│ │ │    0x009a1770 c2f78a00 00000000 3f010000 00000000 ........?.......
│ │ │    0x009a1780 2c0d8b00 00000000 0a000000 00000000 ,...............
│ │ │    0x009a1790 23f58a00 00000000 43000000 00000000 #.......C.......
│ │ │    0x009a17a0 26f58a00 00000000 18000000 00000000 &...............
│ │ │    0x009a17b0 05408b00 00000000 27000000 00000000 .@......'.......
│ │ │    0x009a17c0 4af98a00 00000000 d6000000 00000000 J...............
│ │ │    0x009a17d0 06998b00 00000000 f5000000 00000000 ................
│ │ │    0x009a17e0 0cf68a00 00000000 5f010000 00000000 ........_.......
│ │ │ +  0x009a17f0 29f58a00 00000000 7a000000 00000000 ).......z.......
│ │ │ +  0x009a1800 04f68a00 00000000 be000000 00000000 ................
│ │ │ -  0x009a17f0 04f68a00 00000000 be000000 00000000 ................
│ │ │ -  0x009a1800 29f58a00 00000000 7a000000 00000000 ).......z.......
│ │ │    0x009a1810 a78f8b00 00000000 06000000 00000000 ................
...
│ │ │ @@ -4716,15 +4716,15 @@
│ │ │    0x009b2f50 403b5400 00000000 00000000 00000000 @;T.............
│ │ │    0x009b2f60 2a498b00 00000000 00000000 00000000 *I..............
│ │ │    0x009b2f70 703b5500 00000000 00000000 00000000 p;U.............
│ │ │    0x009b2f80 37498b00 00000000 02030100 00000000 7I..............
│ │ │    0x009b2f90 c08e5500 00000000 00000000 00000000 ..U.............
│ │ │    0x009b2fa0 93e48a00 00000000 02020000 00000000 ................
│ │ │    0x009b2fb0 70745400 00000000 88e29a00 00000000 ptT.............
│ │ │ +  0x009b2fc0 4a028b00 00000000 01030100 00000000 J...............
│ │ │ -  0x009b2fc0 3d028b00 00000000 01030100 00000000 =...............
│ │ │    0x009b2fd0 802a5600 00000000 00000000 00000000 .*V.............
│ │ │    0x009b2fe0 44498b00 00000000 01010100 00000000 DI..............
│ │ │    0x009b2ff0 805a7e00 00000000 00000000 00000000 .Z~.............
│ │ │    0x009b3000 51498b00 00000000 02030200 00000000 QI..............
│ │ │    0x009b3010 606e7e00 00000000 00000000 00000000 `n~.............
│ │ │    0x009b3020 5e498b00 00000000 01050100 00000000 ^I..............
│ │ │    0x009b3030 607c7e00 00000000 00000000 00000000 `|~.............
│ │ ├── readelf --wide --decompress --hex-dump=.data {}
│ │ │ @@ -17,15 +17,15 @@
│ │ │    0x009b70e0 d0908b00 00000000 37e18a00 00000000 ........7.......
│ │ │    0x009b70f0 17dc8a00 00000000 1edc8a00 00000000 ................
│ │ │    0x009b7100 25dc8a00 00000000 2ddc8a00 00000000 %.......-.......
│ │ │    0x009b7110 33dc8a00 00000000 27c58a00 00000000 3.......'.......
│ │ │    0x009b7120 00000000 00000000 00000000 00000000 ................
│ │ │    0x009b7130 00000000 00000000 00000000 00000000 ................
│ │ │    0x009b7140 38dc8a00 00000000 68058b00 00000000 8.......h.......
│ │ │ +  0x009b7150 eff78a00 00000000 00000000 00000000 ................
│ │ │ -  0x009b7150 eaf78a00 00000000 00000000 00000000 ................
│ │ │    0x009b7160 d8448b00 00000000 6e078b00 00000000 .D......n.......
│ │ │    0x009b7170 3cdc8a00 00000000 00000000 00000000 <...............
│ │ │    0x009b7180 40dc8a00 00000000 45dc8a00 00000000 @.......E.......
│ │ │    0x009b7190 45428b00 00000000 4ddc8a00 00000000 EB......M.......
│ │ │    0x009b71a0 56dc8a00 00000000 00000000 00000000 V...............
│ │ │    0x009b71b0 00000000 00000000 00000000 00000000 ................
│ │ │    0x009b71c0 5fdc8a00 00000000 68308b00 00000000 _.......h0......
│ │ │ @@ -50,15 +50,15 @@
...
│ │ │ @@ -5684,15 +5684,15 @@
│ │ │    0x009cd310 12d08b00 00000000 03000000 00000000 ................
│ │ │    0x009cd320 51308b00 00000000 00000000 00000000 Q0..............
│ │ │    0x009cd330 00000000 bc020000 90010000 fa000000 ................
│ │ │    0x009cd340 00000000 00000000 59cf8b00 00000000 ........Y.......
│ │ │    0x009cd350 03000000 00000000 60308b00 00000000 ........`0......
│ │ │    0x009cd360 00000000 00000000 00000000 bc020000 ................
│ │ │    0x009cd370 90010000 fa000000 00000000 00000000 ................
│ │ │ +  0x009cd380 35f58a00 00000000 03000000 00000000 5...............
│ │ │ -  0x009cd380 32f58a00 00000000 03000000 00000000 2...............
│ │ │    0x009cd390 6f308b00 00000000 00000000 00000000 o0..............
│ │ │    0x009cd3a0 00000000 bc020000 90010000 fa000000 ................
│ │ │    0x009cd3b0 00000000 00000000 00f78a00 00000000 ................
│ │ │    0x009cd3c0 03000000 00000000 8cdf8a00 00000000 ................
│ │ │    0x009cd3d0 00000000 00000000 00000000 bc020000 ................
│ │ │    0x009cd3e0 90010000 fa000000 00000000 00000000 ................
│ │ │    0x009cd3f0 0b588b00 00000000 03000000 00000000 .X..............
```
### Notify maintainers

@GaetanLepage
@khaneliman
@mrcjkb
@PerchunPak
@raboof

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/402822
