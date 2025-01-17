From: "tharakadesilva" <tharakadesilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xcrun breaks interactive applications
Date: Fri, 17 Jan 2025 13:37:10 +0000
Message-ID: <358795.c2598385931@nixpkgs.nixlore.dev>
In-Reply-To: <358795@nixpkgs.nixlore.dev>
References: <358795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358795#issuecomment-2598385931
X-GitHub-Login: tharakadesilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `/usr/bin/xcrun` is Apple’s `xcrun`. It should invoke the one from Xcode or the command-line tools.

Ah, then maybe I am doing something wrong...

This is what I am seeing inside a devshell:
```
realpath /usr/bin/xcrun
/usr/bin/xcrun

/usr/bin/xcrun --version
xcrun version 1 (xcbuild)
```
And outside of the devshell, it is using the one from Xcode / command-line tools (as you said).
```
realpath /usr/bin/xcrun
/usr/bin/xcrun

/usr/bin/xcrun --version
xcrun version 70
```
Nothing in the env seems like would affect as well
```
__HM_ZSH_SESS_VARS_SOURCED=1
PWD=/Users/tharakadesilva/git_tree/tharakadesilva/my-project
WARP_USE_SSH_WRAPPER=1
WARP_HONOR_PS1=1
NIX_PATH=/Users/tharakadesilva/.nix-defexpr/channels:nixpkgs=flake:nixpkgs:/nix/var/nix/profiles/per-user/root/channels
__HM_SESS_VARS_SOURCED=1
NIX_PROFILES=/nix/var/nix/profiles/default /Users/tharakadesilva/.nix-profile
XDG_CONFIG_DIRS=/Users/tharakadesilva/.nix-profile/etc/xdg:/run/current-system/sw/etc/xdg:/nix/var/nix/profiles/default/etc/xdg
USER=tharakadesilva
HOMEBREW_PREFIX=/opt/homebrew
INFOPATH=/opt/homebrew/share/info:/opt/homebrew/share/info:
MallocNanoZone=0
WARP_IS_LOCAL_SHELL_SESSION=1
__CFBundleIdentifier=com.todesktop.230313mzl4w4u92
LS_COLORS=di=1;36:ln=35:so=32:pi=33:ex=31:bd=34;46:cd=34;43:su=30;41:sg=30;46:tw=30;42:ow=30;43
COREPACK_ENABLE_AUTO_PIN=0
NIX_SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt
COMMAND_MODE=unix2003
STARSHIP_SHELL=zsh
LANG=en_US.UTF-8
ZSH_TMUX_TERM=screen-256color
CONDA_CHANGEPS1=false
EDITOR=cursor
DIRENV_DIFF=eJzsWFtzoziw_ispniPuYEjVPnhiO_HEMY7tZJJstiiBBIiLAAlzm5r_fgrbmWSd2bOzO-e87UNiUOv7ultqqbv5KhTCxVdhNd5eCxeCdM8x41IVQQYTiDAnaQ0lkZIWFCwPSIolj9ALiZJWqiHb_x4FXEI4gLu0OszIi0qK8gx7DDc_GOH7Ibajkr9jDNMK8I5XOJP4cfaOMynNfZi-vX5_OID3_w6PP7R6QTwGWSeNKWI5QRJHiYSzXQqrnP0DSJHCKshZBqo8T7lwLjxOrtzJeDt2J_P15ufWjEeQ4b9y9yj8X5f0OOenNf1HdiQTvp0LdAjwS2c5m1-5m-vpYjFs2gDhVc6wNEIJywI7LKMmNf1-ZJpcNWMt0aHZy1SWgQd5BAxRLbTREHTS8C6cC5Ppw3ThrKbrIRD-TOl5TdbGRlObNNL8DpGOxIUl91STS4PXAYBFkWLAUQIURdSOZMsHd-JsZ_PF9C-jKiSVWzGMT8eHIMWggCmXRIRrTOs3ztXaeeV8s1DnhWYEraoRi-mdl1gF8Rraw4jZctibGjiwvC74G9vacba_YN47ovvldn67N2vYwiBP0cCoNRI3E7cqUat6pREjQ9WjRI1HbSbLshxSaSsdbfNNTfVGozfKzXa8_b9YO4lXsHrn83a8uRlO-u9fXwQYVJi9CBe__3H-Ing4yBl-ffPzLIMUvQgXL--XGqVhz1iXpjLvGlaYqEyKtmRKkyHK2Mh8XWpMK8w2EU7TF-H8RUCY-4wUFcnpnnG9o_ysiTA9208kNDyrInzGvwMILXbVi3Dx9dv5i0BhhvewA_nFCfng4I6_CBd0l6bfzn_Wr2H2z5tWYV6dYVoTltMM0-onrdxiXv0_GPn32vfXxw80_zFEwny9P5_7kw5-JfoPRL98yjGtmf_G92W8vbyeDkGKP3dWwqudFY_vIuTOoGbwZ61ZjNyruixLqE5u757W8_tdl-Umq7R7mDyWs83ddMbrvs6cWkv12eOOX42mG4uCqPSJ2dxlWnYTy_geGqNdtaVPkaO5_vONq3lPndFt_Ftr7U3vdv31Q5AgUmwVXdvEQZZ_Ce8Uu5xCbq7QytNzoD6v9fg5TVTn8-zWvd9OFpNrat0_dNPuavzpXuXovneWkHD4qIw72fCSNrrM209Pt93G-Rzl4dhiufopC5UaXM6UjT5-MIm-iR6guYxlJXfu1svZ02qOvjzv7ufV86fbgN59yRyvu-nMnvjzaDy5WT9sVB_rIxqUl0-8T8dlvkoK64Yl4LNuTWxAV18W23ntfDamt43W-7tw9axDGXaKD3HctXF_NXqWWTyKF7YCPoNgrfV9A-rQH49XrvugLKO8-e034VyYL93l_PF73iFZsWPD1XI7vnQ2j-5kulo4T7fT5dbdjtdX0-FuVRRRFs6FATZerRZTdzO5cR-m683cWe7Fsia_TricLcZXG_fSuV0dIuoMBAxSlGeAY4x-CzqlKVjH4uYImDjLrbuZbt31seRTfihwZ87a_XQ_X0zeTZkuZ876cuouHXc53s4fpu9k86uls566i4m7vV4791fX7tXl5Tv50nE308Xsg9rVzZV7zM1f1uPVkE4PC-FeO5utCyHzI1N39wnTRZA1hL5Db7bO-s-ZbRA4k6n7WtC-3cOBnGa2EWpKXSSUWXFst42h-a3KyrRTaQZojnDMgSqLiiUqUko8aRhysxztUjwc3iPp-1FJ_F4Q_zs1J3AthEmhExS2qqqzvlW1zjRktWAdMjqz5KBIQuDnNCAhaBgsCsyALKq2qJ4yJYHXZKSw7ShEej1q1KjvPGg1nqK1WmkXoPW9HUkRkEVFVMCO8gp6KQaqrNhAUYAqg9YfStYTXpRAk5hdbPGw4bbW-GYmp1nZR4mqJKU1AinxiJ_TGijy6BTMVZ-OMtXjMedxF6VyW2R9ZpmjMk782jKAnzO8q0jKgS0ap2iD6jQqFVKMtNC0TL-NRxazSZhlfUs9lICAUHRA66Iii_IpQVTH3DDD0mB9WKKgkLMwrGlX2D6T_W7EACJBcCDQROUDvJRlQzGQB5PGlomPMmaVyIpCLzI9TatlENIdxwjoon0Kba3SC8vOMMoQGrwZ2dCKDJNCVTNg7UfqAA0ZLga9H4LCI2EY15bqt7RukkRXO8P3usLnWWHVsWWAEDYJMETtYzwVDVc5CrNE5RnRu6JsvCKzy5qntNegXAx6K8iAImoflzvRaxL1SOVpY6lZrVl1ksU0zLxUzVqbgLAnBVBERTtF9pGnyQbPTDVRirilxMsiOy1629YDtfMo8HpSqEARZdEC-5r6z_hYzXiUplZah76qIC-Lu8Cv09i2er1I1WCwOoMJBrqof_T5n1b077GdkqpR0GqQqDKkMIzsQtcQyXTW86wLIlDAyo-AKo5E8wPWkNs46Uyv8QmkXdumyEQc0i5tlVHgaaDtgSGaovYjl2FpJsSwdG6ERR95BDUKMkyzNyE1Sir3YChPgCHqx236r1P_2059n8gWzuX4tPuxQ60YQU_W9FqPTD221dJQQ-h7NWXWCHKw9wcDRbEObeTBwSG5vOUr4UJ4u4uFc2EzuXltjv51Jyitjj5w6Rb6zuZRfHVKmuAap3mBmbSZ3HwXc5QMqp37IS9PxtupO105l0OS0hTD0FRrXyl8-GTx79PVu877lxPWP233f_H7iXAuuMcSYpymebMY9nSJqyZnCaGhcCHsZxxKtOucVxNc8GG1htPKo7NDpBNv-Nvs1YufRNSlxHsTHc1Kibej_qsQ4VrqMcsPT4fy7PC8e305qNjrL1hewBBWGM1PLTmRbyBFXt6ujj36Uc5_MOoPl-UsheGR5bAfO_Z-LIIMYUpoOCF8KAQOoxnmOX03a2iahItjywT23Sc4fG44uC5cCMeaDRyrtW_f_icAAP__QXMDTg==
_ZSH_TMUX_FIXED_CONFIG=/nix/store/711wl1myxjqy8zv22660jq0m5an11vsb-oh-my-zsh-2024-10-01/share/oh-my-zsh/plugins/tmux/tmux.only.conf
LC_CTYPE=UTF-8
DIRHISTORY_SIZE=30
PATH=node_modules/.bin:/nix/store/f0lm95g31vpknr8jj9xw53cx2rqly2nm-nodejs-20.18.1/bin:/nix/store/3gakp4idgx224rzx23y6502pryd5y6qs-pkg-config-wrapper-0.29.2/bin:/nix/store/kfbwmip99hgd4v7w2hzyba8wb13x3q9p-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin:/nix/store/dka6i6yj8sgws93wc6m0lmqzhk21kq87-libiconv-107/bin:/nix/store/s2cn7m2bsjssjyhl0xpmzm867qjkcv85-coreutils-9.5/bin:/nix/store/5n4nhq1ip73g686cxj78r9igmmzxnbdk-findutils-4.10.0/bin:/nix/store/hvjs56gq5rzgqdfp0mggvnyp9cr0cy7r-diffutils-3.10/bin:/nix/store/q00515dbakw90icdmr8qd8hgbh6b33v0-gnused-4.9/bin:/nix/store/x8qbgqy55qga5sw79a8h56na235avch2-gnugrep-3.11/bin:/nix/store/biggjv82cxnvwkk42y5cbypcsmp8vj85-gawk-5.3.1/bin:/nix/store/pws2sdgmk2smi4ypqwbpm9qvslnz3a0p-gnutar-1.35/bin:/nix/store/5k4vihzd2slw82mv38vkmjngmbl2mx9i-gzip-1.13/bin:/nix/store/zhb305sm62k1pjxnibmh9lpz994f2ybn-bzip2-1.0.8-bin/bin:/nix/store/j2mshll8lvgc21dbmjyfcvlj98z4pl2f-gnumake-4.4.1/bin:/nix/store/7dkrmf9gqhwl6cz766s26j3k4a6z0n00-bash-5.2p37/bin:/nix/store/y1l2hfx3ai20anagh9p43dim4rzsmyfh-patch-2.7.6/bin:/nix/store/y50xjky6bwcianyxxld6dsanylx17fb3-xz-5.6.3-bin/bin:/nix/store/aq6ki584s5gpzhbidw1d566z6an5qn0z-file-5.45/bin:/Users/tharakadesilva/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/opt/homebrew/bin:/opt/homebrew/sbin:/run/current-system/sw/bin:/usr/local/bin:/usr/bin:/usr/sbin:/bin:/sbin:/Users/tharakadesilva/Library/Android/sdk/emulator:/Users/tharakadesilva/Library/Android/sdk/platform-tools
TERM=xterm-256color
GPG_TTY=/dev/ttys003
LOGNAME=tharakadesilva
XDG_DATA_DIRS=/nix/store/f0lm95g31vpknr8jj9xw53cx2rqly2nm-nodejs-20.18.1/share:/nix/store/3gakp4idgx224rzx23y6502pryd5y6qs-pkg-config-wrapper-0.29.2/share:/Users/tharakadesilva/.nix-profile/share:/run/current-system/sw/share:/nix/var/nix/profiles/default/share
HOMEBREW_CELLAR=/opt/homebrew/Cellar
PAGER=less -R
NIX_REMOTE=daemon
TERM_PROGRAM_VERSION=0.44.11
SSH_AUTH_SOCK=/private/tmp/com.apple.launchd.7zr6niaids/Listeners
__NIX_DARWIN_SET_ENVIRONMENT_DONE=1
DIRENV_FILE=/Users/tharakadesilva/git_tree/tharakadesilva/my-project/.envrc
ARCHFLAGS=-arch arm64
SHLVL=3
HOMEBREW_REPOSITORY=/opt/homebrew/Library/.homebrew-is-managed-by-nix
LESS=-R
COLORTERM=truecolor
HOME=/Users/tharakadesilva
SHELL=/bin/zsh
SSH_SOCKET_DIR=~/.ssh
OLDPWD=/Users/tharakadesilva/git_tree/tharakadesilva/my-project
LC_ALL=en_US.UTF-8
ANDROID_HOME=/Users/tharakadesilva/Library/Android/sdk
LSCOLORS=Gxfxcxdxbxegedabagacad
STARSHIP_SESSION_KEY=2095825722882612
DIRENV_WATCHES=eJy8kstu8jAQhd_Fa35sZ3wL7_Gvqqqa2DMQYRIUuymo6rt3UakXqFSQEFsvzvmOv3l4FXusG7ES8n-hqci6wQm3mKj0eUa57utTnYhO3_cZK_3bYy5yScM8RbEQuzHVfkdipT143SjfmoWgQ19qEas6PdPb4o-2ZR4jZlk2OJFM_UTDLDHn8UVyEyGABU2sdUzONaisaX1Ay05bkxhCoxBYMySOJhogA8ro2Bmg1v-CF1S4AV6i4ShVa6Nj01oOQRNFYPIdWZuUItZBMfnQWmObyKy6zicIhADKRVS2ce47nfqCYszlAqoPkp8Krk-J48D9-nPWLTIvOJ5EMw3zcugPZ4a0ay1caejyxjzG7Z0rj7jL91-J-fR3zzw-vgcAAP__V1Nhow==
__CF_USER_TEXT_ENCODING=0x1F5:0x0:0x0
GNUPGHOME=/Users/tharakadesilva/.gnupg
TMPDIR=/var/folders/3w/s6k_tqdx2bq5jd524hk2j7xm0000gn/T/
TERM_PROGRAM=vscode
NIX_USER_PROFILE_DIR=/nix/var/nix/profiles/per-user/tharakadesilva
DIRENV_DIR=-/Users/tharakadesilva/git_tree/tharakadesilva/my-project
TERMINFO_DIRS=/Users/tharakadesilva/.nix-profile/share/terminfo:/run/current-system/sw/share/terminfo:/nix/var/nix/profiles/default/share/terminfo:/usr/share/terminfo
XPC_SERVICE_NAME=0
XPC_FLAGS=0x0
ORIGINAL_XDG_CURRENT_DESKTOP=undefined
CURSOR_TRACE_ID=b0487123bdda412eb83ad4bf56b88cc5
GIT_ASKPASS=/Applications/Cursor.app/Contents/Resources/app/extensions/git/dist/askpass.sh
VSCODE_GIT_ASKPASS_NODE=/Applications/Cursor.app/Contents/Frameworks/Cursor Helper (Plugin).app/Contents/MacOS/Cursor Helper (Plugin)
VSCODE_GIT_ASKPASS_EXTRA_ARGS=
VSCODE_GIT_ASKPASS_MAIN=/Applications/Cursor.app/Contents/Resources/app/extensions/git/dist/askpass-main.js
VSCODE_GIT_IPC_HANDLE=/var/folders/3w/s6k_tqdx2bq5jd524hk2j7xm0000gn/T/vscode-git-8256db514a.sock
VSCODE_INJECTION=1
ZDOTDIR=/Users/tharakadesilva
USER_ZDOTDIR=/Users/tharakadesilva
DEVENV_STATE=/Users/tharakadesilva/git_tree/tharakadesilva/my-project/.devenv/state
__impureHostDeps=/bin/sh /usr/lib/libSystem.B.dylib /usr/lib/system/libunc.dylib /dev/zero /dev/random /dev/urandom /bin/sh
cmakeFlags=
SDKROOT=/nix/store/bbwmxj5wv6nh3cydiyijp80zn30q5svf-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk
NIX_NO_SELF_RPATH=1
NIX_APPLE_SDK_VERSION=110300
__propagatedSandboxProfile=
NIX_DONT_SET_RPATH=1
DEVENV_DOTFILE=/Users/tharakadesilva/git_tree/tharakadesilva/my-project/.devenv
hardeningDisable=
configureFlags=
system=aarch64-darwin
DEVENV_ROOT=/Users/tharakadesilva/git_tree/tharakadesilva/my-project
MACOSX_DEPLOYMENT_TARGET=11.0
PKG_CONFIG=pkg-config
DEVENV_RUNTIME=/var/folders/3w/s6k_tqdx2bq5jd524hk2j7xm0000gn/T/devenv-c632b77
NODE_PATH=/nix/store/f0lm95g31vpknr8jj9xw53cx2rqly2nm-nodejs-20.18.1/lib/node_modules
name=devenv-shell-env
DEVENV_PROFILE=/nix/store/4sp35fx23i8r4ybk8pibwnzahr90gz63-devenv-profile
mesonFlags=
__darwinAllowLocalNetworking=
NIX_ENFORCE_NO_NATIVE=1
CONFIG_SHELL=/nix/store/7dkrmf9gqhwl6cz766s26j3k4a6z0n00-bash-5.2p37/bin/bash
__sandboxProfile=
NIX_CFLAGS_COMPILE= -frandom-seed=fy1wpryrjw
PATH_LOCALE=/nix/store/9g3p7ab034v4h64j92q52gacbvnr87as-locale-118/share/locale
DEVENV_TASKS=[{"after":[],"before":[],"command":"/nix/store/dlgzrryll0sywrp6dqkpxqr1wmdnrr76-devenv-enterShell","description":"Runs when entering the shell","input":{},"name":"devenv:enterShell","status":null},{"after":[],"before":[],"command":null,"description":"Runs when entering the test environment","input":{},"name":"devenv:enterTest","status":null},{"after":[],"before":[],"command":null,"description":"","input":{},"name":"devenv:files","status":null}]
DEVELOPER_DIR=/nix/store/bbwmxj5wv6nh3cydiyijp80zn30q5svf-apple-sdk-11.3
IN_NIX_SHELL=impure
NIX_STORE=/nix/store
SOURCE_DATE_EPOCH=315532800
__propagatedImpureHostDeps=
NIX_DONT_SET_RPATH_FOR_BUILD=1
NIX_IGNORE_LD_THROUGH_GCC=1
NIX_PKG_CONFIG_WRAPPER_TARGET_HOST_aarch64_apple_darwin=1
_=/nix/store/s2cn7m2bsjssjyhl0xpmzm867qjkcv85-coreutils-9.5/bin/env
```
