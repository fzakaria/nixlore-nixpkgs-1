From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Potentially unused dependencies
Date: Mon, 07 Apr 2025 17:46:50 +0000
Message-ID: <396870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396870
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran [`nix-check-deps`](https://github.com/LordGrimmauld/nix-check-deps) against all of our mass rebuild packages.

## Checklist to not break things by accident
Cleaning dependencies helps reduce the load on nixpkgs CI,
reduces flagged vulnerabilities by not depending on old unused stuff, and improves overall maintenance status of packages.

However, removing dependencies that seem unused **is potentially breaking**.
Any removal needs to be researched thoroughly. Following checklist might be helpful:

- [ ] find a potentially unused dependency with `nix-check-deps`
- [ ] upstream package has a commit/PR removing the dependency
- [ ] upstream package has a release that includes the commit/PR doing the remove
- [ ] upstream has a changelog documenting the removal of a dependency (or feature that was the sole last user of a dependency)
- [ ] upstream code does not refer to the dependency (code search tools might be useful here)
- [ ] why did nixpkgs add the dependency? This helps understanding impact of what might potentially break.
    - `git blame`
    - historical issues
    - historical PRs
    - old upstream build scripts referring to the dependency
- [ ] impact assessment
    - what depends on a package?
    - do all the tests still run?
    - [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review) can help, but is not a definitive answer. It just builds, it does not execute.
- [ ] open a pull request against nixpkgs. Be sure to also follow guidelines on [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)
- [ ] add the `closure size` tag to your pull request
- [ ] explain why it is safe to drop the dependency, explain the testing and research done.


## The following mass-rebuild packages were flagged
(this DOES include false-positives, i am working on reducing those):


```
/nix/store/sn63rm809mz3jgam0cq8xlq4760h2hmq-automake-1.16.5.drv has unused dependency: /nix/store/mzkfgphw53nr5g6br11lc492sirl1k7p-autoconf-2.72.drv
/nix/store/127k363mdl58bhad3czlk6swghclkla3-libxml2-2.13.6.drv has unused dependency: /nix/store/810sfqjz9q9zi3wh5rsp8vg98sqg8c30-ncurses-6.5.drv
/nix/store/v7b86xncn5478dk6z1ma3132ng9mvf9i-libxslt-1.1.42.drv has unused dependency: /nix/store/v1l9di97lzsb6wr6szjvm3xv256dr5gd-libxcrypt-4.4.38.drv
/nix/store/v7b86xncn5478dk6z1ma3132ng9mvf9i-libxslt-1.1.42.drv has unused dependency: /nix/store/810sfqjz9q9zi3wh5rsp8vg98sqg8c30-ncurses-6.5.drv
unknown archive format for object: /nix/store/xwv40nwrym7sk4x2bavsnnihda5z5qqr-docbook-xml-4.5.zip
/nix/store/xzjn9x1rkmyrms092kapk29x92hcc30d-sharutils-4.15.2.drv has unused dependency: /nix/store/5h55gpcb1nljrqg6hzrp7bblgjk47h1s-coreutils-9.6.drv
/nix/store/gvpi89ki3wwikxb9b27cdw1xlb1cvhpc-libarchive-3.7.7.drv has unused dependency: /nix/store/xzjn9x1rkmyrms092kapk29x92hcc30d-sharutils-4.15.2.drv
unknown archive format for object: /nix/store/3kdvplhx6q3wq9g19i75d82bhwr537pl-docbook-xml-4.3.zip
/nix/store/rd41gzzz8aar6h2my946dqgmd9gvh010-gtk-doc-1.34.0.drv has unused dependency: /nix/store/8wg9x0750qizmf97rc5917yn84h042ar-docbook-xsl-nons-1.79.2.drv
/nix/store/rd41gzzz8aar6h2my946dqgmd9gvh010-gtk-doc-1.34.0.drv has unused dependency: /nix/store/pdgbmrvwzjpk9a0mb3pwp4wlpfd2r930-docbook-xml-4.3.drv
/nix/store/rd41gzzz8aar6h2my946dqgmd9gvh010-gtk-doc-1.34.0.drv has unused dependency: /nix/store/wbpf44hg7q9hamngf2rcp9vpsszyx6sg-python3.12-lxml-5.3.1.drv
unknown archive format for object: /nix/store/mkgbzcbcfi0wnb9cf243rp3vk3djaj5l-libpsl-0.21.5.tar.lz
/nix/store/blys3a8pwjbvr5x9s3fq01lsx9l4wa27-libpsl-0.21.5.drv has unused dependency: /nix/store/v7b86xncn5478dk6z1ma3132ng9mvf9i-libxslt-1.1.42.drv
/nix/store/cm41732l150h6fyvwyqrd3dx8czlasis-flex-2.6.4.drv has unused dependency: /nix/store/zpmv3xp9b702s8j19gmw4z3vr1vf6ffd-bison-3.8.2.drv
unknown archive format for object: /nix/store/3q9ql8z69p1mmhihn2gn1bi7qz2zg182-deterministic-uname.sh
/nix/store/7g2xr2vsdgfcm69b6d9rcq2i5zvj7znm-perl5.40.0-Net-SSLeay-1.92.drv has unused dependency: /nix/store/m6fq0k2l3kgbxabywyl8sih5mfnf6fa2-zlib-1.3.1.drv
unknown archive format for object: /nix/store/9fggf2bx5p29da89jrbmdh2fcd68m1mx-docbkx412.zip
/nix/store/gr7isnbdnwfsa60ddz9lj8n59m127vrz-docbook2X-0.8.8.drv has unused dependency: /nix/store/127k363mdl58bhad3czlk6swghclkla3-libxml2-2.13.6.drv
/nix/store/gr7isnbdnwfsa60ddz9lj8n59m127vrz-docbook2X-0.8.8.drv has unused dependency: /nix/store/hfmkjm168bjd88rzy2im2lz12lv3218r-groff-1.23.0.drv
/nix/store/xvqbq7s9x0z2v7c4p95386q8z3m7h1q4-git-2.48.1.drv has unused dependency: /nix/store/4i6fhsjs06kz1b00jb1j6sgiydl3hip8-cpio-2.15.drv
/nix/store/qsb20k8l2nlldadxzvc8h18s8g1c44dv-gnutls-3.8.9.drv has unused dependency: /nix/store/i6q71gil1gmdjrdklif65crg4mjz1kp3-lzo-2.10.drv
/nix/store/qsb20k8l2nlldadxzvc8h18s8g1c44dv-gnutls-3.8.9.drv has unused dependency: /nix/store/rv0qibsx7byi9hk2ql2p6c62jwk8lhaf-lzip-1.25.drv
unknown archive format for object: /nix/store/jik02mkz72r2f6hhxnlhp6h5f0fi89gw-expand-response-params.c
unknown archive format for object: /nix/store/f47vxsclsx3b96y83mkxsxgixqgd4l8r-docbook-xml-4.2.zip
/nix/store/fkvcxw0yxw70m46six9226yff5w4byh7-kmod-31.drv has unused dependency: /nix/store/rd41gzzz8aar6h2my946dqgmd9gvh010-gtk-doc-1.34.0.drv
/nix/store/fmg7bp5f9jqpak67vfq8ih1bcbnbgqym-libxcb-1.17.0.drv has unused dependency: /nix/store/v7b86xncn5478dk6z1ma3132ng9mvf9i-libxslt-1.1.42.drv
/nix/store/fmg7bp5f9jqpak67vfq8ih1bcbnbgqym-libxcb-1.17.0.drv has unused dependency: /nix/store/v46g6zf9p0l9a6bdg94nn69qyr80g0wx-xcb-proto-1.17.0.drv
/nix/store/fmg7bp5f9jqpak67vfq8ih1bcbnbgqym-libxcb-1.17.0.drv has unused dependency: /nix/store/83zzfz0dq9jjzqcanafvz099d3c81k8r-libpthread-stubs-0.5.drv
/nix/store/mrrimcc33r3g5kyhb6abps0si5qf8nqi-libX11-1.8.12.drv has unused dependency: /nix/store/83zzfz0dq9jjzqcanafvz099d3c81k8r-libpthread-stubs-0.5.drv
/nix/store/ghbgdshcnp52hla2bcgvl0qm1gaw0773-gi-docgen-2025.3.drv has unused dependency: /nix/store/m912q5z5089zj6qyy661braxk8qyghpj-python3.12-packaging-24.2.drv
/nix/store/ghbgdshcnp52hla2bcgvl0qm1gaw0773-gi-docgen-2025.3.drv has unused dependency: /nix/store/fw9ffdv2lk54jfnbahqm8gmjkqpklbvk-python3.12-toml-0.10.2.drv
/nix/store/ghbgdshcnp52hla2bcgvl0qm1gaw0773-gi-docgen-2025.3.drv has unused dependency: /nix/store/xhx4rrh1mr27icw95bhz5vj5gwy9sgi9-python3.12-jinja2-3.1.6.drv
/nix/store/ghbgdshcnp52hla2bcgvl0qm1gaw0773-gi-docgen-2025.3.drv has unused dependency: /nix/store/j95966kh9gxx8i83whf7lbg8p35cv6zx-python3.12-typogrify-2.1.0.drv
/nix/store/mcv77a0dhi92cbcdvz1yagd5md66pbg1-glib-2.82.5.drv has unused dependency: /nix/store/02n1fhfyr16ycrypzz25cxrcsvfw6qcr-libsystemtap-5.2.drv
/nix/store/mcv77a0dhi92cbcdvz1yagd5md66pbg1-glib-2.82.5.drv has unused dependency: /nix/store/alc02jf9l507xy4h4k43s3r473b28fxg-gnum4-1.4.19.drv
/nix/store/aya8ax8kdllrd8sy60xwp9dnds8ajjwz-linux-pam-1.6.1.drv has unused dependency: /nix/store/j9f9x7whrxhs45djlwq0x99inflmhbrs-cracklib-2.10.0.drv
/nix/store/psly7qadhmr1x3kky0sn2p93vjzap2f3-libseccomp-2.6.0.drv has unused dependency: /nix/store/rpil8i20a09g2b34lknldxsz2xyxj9hq-getopt-1.1.6.drv
/nix/store/kbdpjxl6cdcvpdydn154nfxr9vpvb2g3-libdeflate-1.23.drv has unused dependency: /nix/store/m6fq0k2l3kgbxabywyl8sih5mfnf6fa2-zlib-1.3.1.drv
/nix/store/9hp9kmwx41m7dnjk62zxpw64njcsdpn1-systemd-minimal-libs-257.3.drv has unused dependency: /nix/store/d7ss4bzfkc4xa4xwp9wxcb5k9rlwqh9j-kexec-tools-2.0.29.drv
/nix/store/9hp9kmwx41m7dnjk62zxpw64njcsdpn1-systemd-minimal-libs-257.3.drv has unused dependency: /nix/store/v1l9di97lzsb6wr6szjvm3xv256dr5gd-libxcrypt-4.4.38.drv
/nix/store/jf9iry957kinrg8pjy193735fwiym61h-cairo-1.18.2.drv has unused dependency: /nix/store/8wg9x0750qizmf97rc5917yn84h042ar-docbook-xsl-nons-1.79.2.drv
/nix/store/4g7ac6skxg1fiq6w80pq86s02isyhvw8-graphviz-12.2.1.drv has unused dependency: /nix/store/dymxfpr8hs6pbpn276gc6pbrl92cl1gn-libjpeg-turbo-3.0.4.drv
/nix/store/4g7ac6skxg1fiq6w80pq86s02isyhvw8-graphviz-12.2.1.drv has unused dependency: /nix/store/gnvvj1xwqshc285kj2qhxw74m1hcjbig-libXpm-3.5.17.drv
/nix/store/4g7ac6skxg1fiq6w80pq86s02isyhvw8-graphviz-12.2.1.drv has unused dependency: /nix/store/24nhfv0w3xndpb4d73rn101zy4bdxraz-libXaw-1.0.16.drv
unknown archive format for object: /nix/store/cbxrpad81y7jldf3qwzyy35544b9myp1-docbook-xml-4.4.zip
/nix/store/zckzi8fb4ddywbhz3gh2ck98h37b828y-dbus-1.14.10.drv has unused dependency: /nix/store/7ykjk08xma2377il1clg9r9d35lwsvrl-libSM-1.2.5.drv
/nix/store/j24vxq7kqx6w3s20jhfv14ychqr9a9zk-boost-1.87.0.drv has unused dependency: /nix/store/90kk2mv9zarq3g4w2sq4c6lc8ap6kl23-expat-2.6.4.drv
/nix/store/mmafsdmwias3074bqwnx6qn0myxylfl2-mscgen-0.20.drv has unused dependency: /nix/store/6fjiy97s0gpgivzmgm5m8qv978pdqmld-libpng-apng-1.6.46.drv
/nix/store/mmafsdmwias3074bqwnx6qn0myxylfl2-mscgen-0.20.drv has unused dependency: /nix/store/dymxfpr8hs6pbpn276gc6pbrl92cl1gn-libjpeg-turbo-3.0.4.drv
/nix/store/cnd3b97n3y8snfdn9dfpin5403mydn7m-itstool-2.0.7.drv has unused dependency: /nix/store/127k363mdl58bhad3czlk6swghclkla3-libxml2-2.13.6.drv
/nix/store/jpav1w9mqmipmpd9xzpgxpq0l87hwzqi-tpm2-tss-4.1.3.drv has unused dependency: /nix/store/lxzhx5nsn1672nwk9abbb7fz5vfhlygy-libgcrypt-1.10.3.drv
/nix/store/fifscp6qmym5b9lnhjvfqqvs53j2az12-wayland-1.23.1.drv has unused dependency: /nix/store/8wg9x0750qizmf97rc5917yn84h042ar-docbook-xsl-nons-1.79.2.drv
/nix/store/fifscp6qmym5b9lnhjvfqqvs53j2az12-wayland-1.23.1.drv has unused dependency: /nix/store/3njy4wqadj76vglnmwi3lmgwrnw2jykm-docbook-xml-4.2.drv
/nix/store/fifscp6qmym5b9lnhjvfqqvs53j2az12-wayland-1.23.1.drv has unused dependency: /nix/store/6dkbqy7bhck7yl61lv9scw2s3xm8ngjn-docbook-xml-4.5.drv
/nix/store/hs0aav77avgphih5kb6k6f15nn2i6wbb-dconf-0.40.0.drv has unused dependency: /nix/store/cixgj9rdhds8x3mp1dhyzk3l6m4xhplv-bash-completion-2.16.0.drv
/nix/store/hs0aav77avgphih5kb6k6f15nn2i6wbb-dconf-0.40.0.drv has unused dependency: /nix/store/f8hicvqbdq3rd9wpjl4skk5npchnh7wj-vala-0.56.17.drv
/nix/store/arznfzyfiblfy1f479x3vb67va0s95wv-libdrm-2.4.124.drv has unused dependency: /nix/store/83zzfz0dq9jjzqcanafvz099d3c81k8r-libpthread-stubs-0.5.drv
/nix/store/1sdx3id45gv453flmnyphz2g7akkv31w-pandoc-cli-3.1.11.1.drv has unused dependency: /nix/store/7mmzja5kr1kbh3mqq1463n8m7pmvjwqv-wai-extra-3.1.15.drv
/nix/store/1sdx3id45gv453flmnyphz2g7akkv31w-pandoc-cli-3.1.11.1.drv has unused dependency: /nix/store/jr4ba6mbhn2419kzlxv73lswfpnwzazm-pandoc-server-0.1.0.5.drv
/nix/store/1sdx3id45gv453flmnyphz2g7akkv31w-pandoc-cli-3.1.11.1.drv has unused dependency: /nix/store/z52k6i6gzblcklan67bqkdzfdfxfvpli-hslua-cli-1.4.3.drv
/nix/store/1sdx3id45gv453flmnyphz2g7akkv31w-pandoc-cli-3.1.11.1.drv has unused dependency: /nix/store/9dncjyvkv2fs9l3pxq7xy9abqp9byrqz-pandoc-lua-engine-0.2.1.2.drv
/nix/store/09rirsr98dr7kirxbikzf8jnj8av2qrp-vulkan-loader-1.4.304.0.drv has unused dependency: /nix/store/6wa9psv7lvvl3s4ah30929g0cprmxyzn-libXrandr-1.5.4.drv
/nix/store/09rirsr98dr7kirxbikzf8jnj8av2qrp-vulkan-loader-1.4.304.0.drv has unused dependency: /nix/store/fmg7bp5f9jqpak67vfq8ih1bcbnbgqym-libxcb-1.17.0.drv
/nix/store/09rirsr98dr7kirxbikzf8jnj8av2qrp-vulkan-loader-1.4.304.0.drv has unused dependency: /nix/store/fifscp6qmym5b9lnhjvfqqvs53j2az12-wayland-1.23.1.drv
/nix/store/09rirsr98dr7kirxbikzf8jnj8av2qrp-vulkan-loader-1.4.304.0.drv has unused dependency: /nix/store/mrrimcc33r3g5kyhb6abps0si5qf8nqi-libX11-1.8.12.drv
/nix/store/rchxkvksv72fhk818kmg499iyy89y6bz-ruby-3.3.6.drv has unused dependency: /nix/store/w079lykx4bphmbr3xc6bg29h0k2lds3w-gdbm-1.24.drv
/nix/store/rchxkvksv72fhk818kmg499iyy89y6bz-ruby-3.3.6.drv has unused dependency: /nix/store/80jk0rzmx9g2gghvlmkxxf073mv69wsr-readline-8.2p13.drv
/nix/store/ngsqxlg0n8r2fg4lgs52bk0dra5zhqdf-libjack2-1.9.22.drv has unused dependency: /nix/store/80jk0rzmx9g2gghvlmkxxf073mv69wsr-readline-8.2p13.drv
/nix/store/ngsqxlg0n8r2fg4lgs52bk0dra5zhqdf-libjack2-1.9.22.drv has unused dependency: /nix/store/f8v88p7fl94nw0jwv9vjyz6pj8sl940p-libsndfile-1.2.2.drv
/nix/store/ngsqxlg0n8r2fg4lgs52bk0dra5zhqdf-libjack2-1.9.22.drv has unused dependency: /nix/store/76cy6hhw9w8a5a5rp3961fr55jcwgr14-eigen-3.4.0-unstable-2022-05-19.drv
/nix/store/wrq5wv87wpyi5x4vqk5vqc69r6zcp8b8-speex-1.2.1.drv has unused dependency: /nix/store/gzx902h0nllr9lgklwsn2j9im7nkrl6k-fftw-single-3.3.10.drv
/nix/store/fkh8fhyrzy6ymcdzb914v1fnbpd22nn9-boost-1.87.0.drv has unused dependency: /nix/store/90kk2mv9zarq3g4w2sq4c6lc8ap6kl23-expat-2.6.4.drv
/nix/store/2d9yvnyq0ag89s54pcbg8f9k8q7hvv6x-ghostscript-10.05.0.drv has unused dependency: /nix/store/90kk2mv9zarq3g4w2sq4c6lc8ap6kl23-expat-2.6.4.drv
/nix/store/6h9zkybz9csncl8rxa96w72j4lrbww54-cups-2.4.11.drv has unused dependency: /nix/store/6fjiy97s0gpgivzmgm5m8qv978pdqmld-libpng-apng-1.6.46.drv
/nix/store/6h9zkybz9csncl8rxa96w72j4lrbww54-cups-2.4.11.drv has unused dependency: /nix/store/fz3yg5c4jg4q50i2c6gig4d1rra9swvv-libtiff-4.7.0.drv
/nix/store/mg1fkal5xx92l2fhc6dcvk4w6f8acqn7-python3.12-dnspython-2.7.0.drv has unused dependency: /nix/store/yqc73mrjca1522qq0nfgmd0824y775ah-python3.12-cryptography-44.0.2.drv
/nix/store/mg1fkal5xx92l2fhc6dcvk4w6f8acqn7-python3.12-dnspython-2.7.0.drv has unused dependency: /nix/store/xda1zz1li0g488lq776cga780pcmb2yn-nss-cacert-3.108.drv
/nix/store/64219vhdzqgq5gfniwysia3idsjzm0by-xcb-util-0.4.1.drv has unused dependency: /nix/store/7qy7i0mdhywfq05l9817ljzh9fwmf496-xorgproto-2024.1.drv
/nix/store/64219vhdzqgq5gfniwysia3idsjzm0by-xcb-util-0.4.1.drv has unused dependency: /nix/store/hjl4nsngl1hlmp8f3v0f83l9vch5f35d-gperf-3.1.drv
/nix/store/ijqxgshxs6bx6nfibi2vmklr59a8ah8v-wayland-protocols-1.41.drv has unused dependency: /nix/store/fifscp6qmym5b9lnhjvfqqvs53j2az12-wayland-1.23.1.drv
/nix/store/pqqyi4gfgybbmb3g44x40npry7gmd7mb-xcb-util-image-0.4.1.drv has unused dependency: /nix/store/hjl4nsngl1hlmp8f3v0f83l9vch5f35d-gperf-3.1.drv
/nix/store/nzmbxvx5afxdd7n31lhaxdfdj0i7p1r8-xcb-util-wm-0.4.2.drv has unused dependency: /nix/store/7qy7i0mdhywfq05l9817ljzh9fwmf496-xorgproto-2024.1.drv
/nix/store/nzmbxvx5afxdd7n31lhaxdfdj0i7p1r8-xcb-util-wm-0.4.2.drv has unused dependency: /nix/store/hjl4nsngl1hlmp8f3v0f83l9vch5f35d-gperf-3.1.drv
/nix/store/51msm13pxb89vq89jyaadxgaqrrf5lmp-xcb-util-keysyms-0.4.1.drv has unused dependency: /nix/store/hjl4nsngl1hlmp8f3v0f83l9vch5f35d-gperf-3.1.drv
/nix/store/aajlr1x2yi2gpksq1fqzmxr2amgvxnlv-xcb-util-renderutil-0.3.10.drv has unused dependency: /nix/store/hjl4nsngl1hlmp8f3v0f83l9vch5f35d-gperf-3.1.drv
/nix/store/480ahksya4xa2siv4d4i7nc3jgd0yk9x-tinysparql-3.8.2.drv has unused dependency: /nix/store/nazr944llaliap9jgfgblvp5apgwqz12-util-linux-minimal-2.40.4.drv
unknown archive format for object: /nix/store/sbriwniirsbc4xy9k4ndmvi4s1a9cy7c-furo-2024.8.6-py3-none-any.whl
/nix/store/mnzsz29dvim9zhj9vk658hv3gwp0s3fm-perl5.40.0-Text-WrapI18N-0.06.drv has unused dependency: /nix/store/2837v000nmzapg0j87w6hqr3zain72id-glibc-locales-2.40-66.drv
/nix/store/z5wxi9p017a7hxx6gw378imhi96kg3z6-git-minimal-2.48.1.drv has unused dependency: /nix/store/4i6fhsjs06kz1b00jb1j6sgiydl3hip8-cpio-2.15.drv
unknown archive format for object: /nix/store/2r7dbaj3kmmjmjv7nbyh4i4pb59lv6l2-olefile-0.47.zip
/nix/store/q3w3fwddl68dgwg4262hax2bz2608sql-python3.12-pillow-11.1.0.drv has unused dependency: /nix/store/v0lxq788v4wax0v2nzhwiy6m8r1km756-python3.12-tkinter-3.12.9.drv
unknown archive format for object: /nix/store/93x5q88x3rwg0yfd3rwajnmbwff29awn-skia_pathops-0.8.0.post2.zip
unknown archive format for object: /nix/store/y9da8gaafxg0nz0agzqwixal21s2ldix-zopfli-0.2.3.zip
/nix/store/8r43ryy32apclj9a0rnwq67s9m0rym0s-python3.12-matplotlib-3.10.1.drv has unused dependency: /nix/store/2d9yvnyq0ag89s54pcbg8f9k8q7hvv6x-ghostscript-10.05.0.drv
/nix/store/8r43ryy32apclj9a0rnwq67s9m0rym0s-python3.12-matplotlib-3.10.1.drv has unused dependency: /nix/store/gxsw3gljdfx7760xg37brlrpdi6r06g1-tk-8.6.15.drv
/nix/store/blclnd4fl7w1jjxrfvaj8gf3669f817f-boost-1.87.0.drv has unused dependency: /nix/store/90kk2mv9zarq3g4w2sq4c6lc8ap6kl23-expat-2.6.4.drv
unknown archive format for object: /nix/store/2r7dbaj3kmmjmjv7nbyh4i4pb59lv6l2-olefile-0.47.zip
/nix/store/2499zkhh8kkkp0vhnwhya5gv9irg05r8-python3.13-pillow-11.1.0.drv has unused dependency: /nix/store/g44zszgaqpxvncyi0jrhi78bs846kyjy-python3.13-tkinter-3.13.2.drv
/nix/store/shjviiyy8a023bzh91g8hc0r2xl0ywpk-libgudev-238.drv has unused dependency: /nix/store/2837v000nmzapg0j87w6hqr3zain72id-glibc-locales-2.40-66.drv
/nix/store/hjanspk4d096i7hvclba2a5l6p3v1kas-gstreamer-1.24.10.drv has unused dependency: /nix/store/cixgj9rdhds8x3mp1dhyzk3l6m4xhplv-bash-completion-2.16.0.drv
unknown archive format for object: /nix/store/93x5q88x3rwg0yfd3rwajnmbwff29awn-skia_pathops-0.8.0.post2.zip
unknown archive format for object: /nix/store/y9da8gaafxg0nz0agzqwixal21s2ldix-zopfli-0.2.3.zip
/nix/store/jq1v5cd5xw9jl3438jsxnqg3mjglix02-python3.13-matplotlib-3.10.1.drv has unused dependency: /nix/store/gxsw3gljdfx7760xg37brlrpdi6r06g1-tk-8.6.15.drv
/nix/store/jq1v5cd5xw9jl3438jsxnqg3mjglix02-python3.13-matplotlib-3.10.1.drv has unused dependency: /nix/store/2d9yvnyq0ag89s54pcbg8f9k8q7hvv6x-ghostscript-10.05.0.drv
/nix/store/qs6whmqfxlp8m92fwpwv9vvm7plisczv-libmbim-1.30.0.drv has unused dependency: /nix/store/cixgj9rdhds8x3mp1dhyzk3l6m4xhplv-bash-completion-2.16.0.drv
/nix/store/60wnj9psmyw934iwzcfsdcx9adpqfiwz-libqmi-1.34.0.drv has unused dependency: /nix/store/cixgj9rdhds8x3mp1dhyzk3l6m4xhplv-bash-completion-2.16.0.drv
/nix/store/m9hqcjn2mb7kpl8qn7l2gasz9pjan0ik-modemmanager-1.22.0.drv has unused dependency: /nix/store/5vlkicxc9f9nm2kn7nvsbj170lab678h-ppp-2.5.2.drv
/nix/store/m9hqcjn2mb7kpl8qn7l2gasz9pjan0ik-modemmanager-1.22.0.drv has unused dependency: /nix/store/cixgj9rdhds8x3mp1dhyzk3l6m4xhplv-bash-completion-2.16.0.drv
/nix/store/zxvalsmfp7f38yrgd82nncjmc5rfyzc7-libcanberra-0.30.drv has unused dependency: /nix/store/fp0lxisk7bb8g5xhajhn3zcmpbgn8hk9-gst-plugins-base-1.24.10.drv
/nix/store/p4m8zw34w7nyy8rim0vladsxzh34hz61-librsvg-2.59.2.drv has unused dependency: /nix/store/f8hicvqbdq3rd9wpjl4skk5npchnh7wj-vala-0.56.17.drv
/nix/store/l4zj800yy8dqdw8c5bvkr4d6jc0n07lx-libebur128-1.2.6.drv has unused dependency: /nix/store/mqij76h4zs53xpi0cdnaj4hb84b8inrn-speexdsp-1.2.1.drv
/nix/store/bxc6fywl6nkinrh9ikzmnbdk60ypirlw-python3.12-sniffio-1.3.1.drv has unused dependency: /nix/store/2837v000nmzapg0j87w6hqr3zain72id-glibc-locales-2.40-66.drv
/nix/store/nll9dfk5aikqvrd6b87lax2yf4nawbg7-python3.13-sniffio-1.3.1.drv has unused dependency: /nix/store/2837v000nmzapg0j87w6hqr3zain72id-glibc-locales-2.40-66.drv
/nix/store/gzs87jf5wwawhizy5mk6fim9j48qhbhs-libva-2.22.0.drv has unused dependency: /nix/store/y7mi2gjnxdhxdv4wyk8m36ykq5bkr4g4-libffi-3.4.6.drv
/nix/store/krrkhhd5vs17c7mx5zrqivf0rrl8w8kq-nodejs-22.14.0.drv has unused dependency: /nix/store/6m77slvi2mjfl2vayi6b0by7gp950kg1-http-parser-2.9.4.drv
unknown archive format for object: /nix/store/sbriwniirsbc4xy9k4ndmvi4s1a9cy7c-furo-2024.8.6-py3-none-any.whl
/nix/store/sr0b97z0v68s7ghjfwir3zficbsgp1vq-mercurial-6.9.1.drv has unused dependency: /nix/store/ynjzlv9imb454l80sifdqjc2mm02di8p-python3.12-docutils-0.21.2.drv
/nix/store/6mfwqqrl87imydd5al53d48266z2ylb7-libXScrnSaver-1.2.4.drv has unused dependency: /nix/store/4wz56ajmg4yjx4s16kxfldrwqnkhkgkc-util-macros-1.20.2.drv
unknown archive format for object: /nix/store/x9fdr7w4lbhgfk5l7sq8cqgc7amjhl1h-ed-1.21.tar.lz
/nix/store/87cr3l1gp6299gjwsxlk4xkpmv7zs830-bc-1.08.1.drv has unused dependency: /nix/store/cm41732l150h6fyvwyqrd3dx8czlasis-flex-2.6.4.drv
/nix/store/r9yzj6xb2sb28238n4qfvpdz4yjrcz2q-python3.13-dnspython-2.7.0.drv has unused dependency: /nix/store/dmazqzakp4id28bpx6pzlgqawv2w7j8h-python3.13-cryptography-44.0.2.drv
/nix/store/r9yzj6xb2sb28238n4qfvpdz4yjrcz2q-python3.13-dnspython-2.7.0.drv has unused dependency: /nix/store/xda1zz1li0g488lq776cga780pcmb2yn-nss-cacert-3.108.drv
/nix/store/5iy4facclqy2syfw65dhvmbcy6w6chkz-mercurial-6.9.1.drv has unused dependency: /nix/store/s5hfi31pf1sgjvn1y6lbd81pp5vkkd8x-python3.13-docutils-0.21.2.drv
/nix/store/hm36zwwr5dmyvx47v92xzz0xv9skvc0l-gst-plugins-bad-1.24.10.drv has unused dependency: /nix/store/nq5kqm0l2c7q1adsj96m47dq1nv92pba-xvidcore-1.3.7.drv
/nix/store/hm36zwwr5dmyvx47v92xzz0xv9skvc0l-gst-plugins-bad-1.24.10.drv has unused dependency: /nix/store/3h6cdbd38zkyxfg95k7nnnq2n88cr84p-sord-0.16.18.drv
/nix/store/hm36zwwr5dmyvx47v92xzz0xv9skvc0l-gst-plugins-bad-1.24.10.drv has unused dependency: /nix/store/x4jvkyls1h1rw2nswdpy4dl1yvlfbhbk-sratom-0.6.18.drv
/nix/store/hm36zwwr5dmyvx47v92xzz0xv9skvc0l-gst-plugins-bad-1.24.10.drv has unused dependency: /nix/store/0sx3fw5xkm08afqg1bd794ygbi6ixhrf-libkate-0.4.1.drv
/nix/store/hm36zwwr5dmyvx47v92xzz0xv9skvc0l-gst-plugins-bad-1.24.10.drv has unused dependency: /nix/store/kr7wxy4gdzhj09f9mch3nq1hjgg0isyf-libmpeg2-0.5.1.drv
/nix/store/hm36zwwr5dmyvx47v92xzz0xv9skvc0l-gst-plugins-bad-1.24.10.drv has unused dependency: /nix/store/81fz90lcxgnbflryxcb70by9v8ns23df-glu-9.0.3.drv
/nix/store/hm36zwwr5dmyvx47v92xzz0xv9skvc0l-gst-plugins-bad-1.24.10.drv has unused dependency: /nix/store/2wq245mrg8clc8pyxajk3nw6iz12bcdl-libvdpau-1.5.drv
/nix/store/pif1qzrylgz7ba8njs1q5baqjqkvpfvd-xterm-397.drv has unused dependency: /nix/store/yibvv4hvl6hl05v4817fzp80z7zpwrky-luit-20240910.drv
/nix/store/6gk55kdny2rny8r5a6br68dpn9zfqjc0-imlib2-1.12.3.drv has unused dependency: /nix/store/1736bbl4dvhwp2p3swz1gca8ny7p6ywq-libXft-2.3.8.drv
/nix/store/jhss9w1qcaa3g41d4zf4q39apypk3cag-rust-bindgen-unwrapped-0.71.1.drv has unused dependency: /nix/store/wsqrlzxi1j9irplavqll25v4vxc4aqx6-clang-19.1.7.drv
/nix/store/8nqksxr8p72f5y859pbfxg60ja2ywrpn-libcaca-0.99.beta20.drv has unused dependency: /nix/store/s6ggln67xp8wyyqxxsa1mhk89215rw3a-libXext-1.3.6.drv
/nix/store/r3bif1wfhbmkva05badwiqaxxyqfwznx-libassuan-3.0.2.drv has unused dependency: /nix/store/pygiyxzyhxcjd4mhqi0x7mgjcghiwm3b-npth-1.8.drv
/nix/store/nrfbcbsjkpydyrsp6v8p9a2w103fx2y4-freeglut-3.6.0.drv has unused dependency: /nix/store/ib64b0ib01mv81dwlqzj1fhr61ib15bb-libICE-1.1.2.drv
/nix/store/nrfbcbsjkpydyrsp6v8p9a2w103fx2y4-freeglut-3.6.0.drv has unused dependency: /nix/store/81fz90lcxgnbflryxcb70by9v8ns23df-glu-9.0.3.drv
/nix/store/cnggqqh6c5w04m0n4awx22rv64brg6im-gnupg-2.4.7.drv has unused dependency: /nix/store/lgkiwyjjs7s08ik9v71d1hhyljvf8myj-adns-1.6.1.drv
/nix/store/cnggqqh6c5w04m0n4awx22rv64brg6im-gnupg-2.4.7.drv has unused dependency: /nix/store/w1cyyg0aaq4r43spg0m70fmqsdbngsxg-gettext-0.22.5.drv
/nix/store/rjnsah8gwzfy96v4s7dpghzihyqjx7qb-gst-plugins-good-1.24.10.drv has unused dependency: /nix/store/810sfqjz9q9zi3wh5rsp8vg98sqg8c30-ncurses-6.5.drv
/nix/store/rjnsah8gwzfy96v4s7dpghzihyqjx7qb-gst-plugins-good-1.24.10.drv has unused dependency: /nix/store/9gppf97icz41rc74sw5xxfbxqh57hn5z-libXi-1.8.2.drv
/nix/store/rjnsah8gwzfy96v4s7dpghzihyqjx7qb-gst-plugins-good-1.24.10.drv has unused dependency: /nix/store/fifscp6qmym5b9lnhjvfqqvs53j2az12-wayland-1.23.1.drv
/nix/store/gaxqbjvy9myjsc73hgjxiz80v8fy59sn-xcb-util-cursor-0.1.5.drv has unused dependency: /nix/store/hjl4nsngl1hlmp8f3v0f83l9vch5f35d-gperf-3.1.drv
unknown archive format for object: /nix/store/r0vxhykvv6agbbkfp6qijz5yg4sj2qbd-dune-3.17.2.tbz
/nix/store/qlzrdl3c5yjn73r33j0c9zi6my4w61j8-gtk4-4.16.12.drv has unused dependency: /nix/store/7ykjk08xma2377il1clg9r9d35lwsvrl-libSM-1.2.5.drv
/nix/store/qkgrb8v2ikxphb8raj8s0wd5rd7aip32-grpc-1.70.0.drv has unused dependency: /nix/store/27js0n1n41i6llkwyx0cxjjv69s9wsnl-libnsl-2.0.1.drv
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/396870
